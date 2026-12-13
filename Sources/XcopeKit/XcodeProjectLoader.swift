import Foundation

/// Reads `project.pbxproj` by converting it to JSON with `plutil`. No third-party parser needed.
struct XcodeProject {
    struct Target {
        let id: String
        let name: String
        let isTest: Bool
        /// File paths relative to the repository root
        let files: [String]
        /// Directories relative to the repository root (Xcode 16 synchronized folders, folder references)
        let directories: [String]
        /// Ids of targets in the same project
        let targetDependencies: [String]
        /// (product name, local package directory or nil)
        let packageProducts: [(name: String, packageDirectory: String?)]
        /// File name of the product this target builds, e.g. `Core.framework`
        let productPath: String?
        /// File names of products this target links or embeds. Used to find implicit dependencies on targets in other projects (Tuist multi-project setups).
        let linkedProducts: [String]
        /// Explicit dependencies on targets in other projects: (.xcodeproj path relative to the repository, target name)
        let crossProjectDependencies: [(project: String, target: String)]
    }

    /// `.xcodeproj` path relative to the repository root
    let path: String
    let targets: [Target]
}

enum XcodeProjectLoader {
    static func load(projectPath: String, root: URL) throws -> XcodeProject {
        let pbxproj = root.appendingPathComponent(projectPath).appendingPathComponent("project.pbxproj")
        let json = try Shell.run(["plutil", "-convert", "json", "-o", "-", pbxproj.path])
        guard let plist = try JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any],
              let objects = plist["objects"] as? [String: [String: Any]],
              let rootID = plist["rootObject"] as? String,
              let rootObject = objects[rootID]
        else { throw LoaderError.invalidProject(projectPath) }

        // Project directory = folder containing the .xcodeproj (+ projectDirPath)
        var projectDir = PathUtil.parent(projectPath)
        if let dirPath = rootObject["projectDirPath"] as? String, !dirPath.isEmpty {
            projectDir = PathUtil.join(projectDir, dirPath)
        }

        let paths = resolvePaths(objects: objects, mainGroup: rootObject["mainGroup"] as? String, projectDir: projectDir)

        // Local package references (Xcode 15+): XCLocalSwiftPackageReference.relativePath
        var localPackages: [String: String] = [:]
        for (id, object) in objects where object["isa"] as? String == "XCLocalSwiftPackageReference" {
            if let relative = object["relativePath"] as? String {
                localPackages[id] = PathUtil.join(projectDir, relative)
            }
        }

        var targets: [XcodeProject.Target] = []
        for targetID in rootObject["targets"] as? [String] ?? [] {
            guard let target = objects[targetID],
                  target["isa"] as? String == "PBXNativeTarget",
                  let name = target["name"] as? String
            else { continue }

            let productType = target["productType"] as? String ?? ""
            let isTest = productType.contains("unit-test") || productType.contains("ui-testing")

            var files: [String] = []
            var directories: [String] = []
            var linkedProducts: [String] = []

            for phaseID in target["buildPhases"] as? [String] ?? [] {
                guard let phase = objects[phaseID] else { continue }
                let phaseISA = phase["isa"] as? String
                for buildFileID in phase["files"] as? [String] ?? [] {
                    guard let ref = objects[buildFileID]?["fileRef"] as? String, let file = objects[ref] else { continue }
                    // Build products (a .framework built by another target, etc.) are dependencies, not owned files.
                    if file["sourceTree"] as? String == "BUILT_PRODUCTS_DIR", let path = file["path"] as? String {
                        linkedProducts.append((path as NSString).lastPathComponent)
                        continue
                    }
                    // Other Frameworks phase entries (system frameworks, etc.) are not owned files.
                    if phaseISA == "PBXFrameworksBuildPhase" { continue }
                    collect(ref: ref, objects: objects, paths: paths, files: &files, directories: &directories)
                }
            }

            let productPath = (target["productReference"] as? String)
                .flatMap { objects[$0]?["path"] as? String }
                .map { ($0 as NSString).lastPathComponent }

            // Xcode 16 synchronized folder: everything under it belongs to this target
            for groupID in target["fileSystemSynchronizedGroups"] as? [String] ?? [] {
                if let dir = paths[groupID] { directories.append(dir) }
            }

            // Info.plist and entitlements named in build settings are owned files too.
            files += settingFiles(target: target, objects: objects, projectDir: projectDir)

            var targetDependencies: [String] = []
            var crossProject: [(String, String)] = []
            for dependencyID in target["dependencies"] as? [String] ?? [] {
                guard let dependency = objects[dependencyID] else { continue }
                if let local = dependency["target"] as? String {
                    targetDependencies.append(local)
                } else if let proxyID = dependency["targetProxy"] as? String,
                          let proxy = objects[proxyID],
                          let portal = proxy["containerPortal"] as? String,
                          portal != rootID,
                          let projectPath = paths[portal],
                          let remoteName = proxy["remoteInfo"] as? String {
                    crossProject.append((projectPath, remoteName))
                }
            }

            let packageProducts: [(String, String?)] = (target["packageProductDependencies"] as? [String] ?? [])
                .compactMap { id in
                    guard let product = objects[id], let productName = product["productName"] as? String else { return nil }
                    let packageDir = (product["package"] as? String).flatMap { localPackages[$0] }
                    return (productName, packageDir)
                }

            targets.append(.init(
                id: targetID, name: name, isTest: isTest,
                files: files, directories: directories,
                targetDependencies: targetDependencies,
                packageProducts: packageProducts,
                productPath: productPath,
                linkedProducts: linkedProducts,
                crossProjectDependencies: crossProject
            ))
        }

        return XcodeProject(path: projectPath, targets: targets)
    }

    private static func collect(
        ref: String,
        objects: [String: [String: Any]],
        paths: [String: String],
        files: inout [String],
        directories: inout [String]
    ) {
        guard let object = objects[ref] else { return }
        let isa = object["isa"] as? String
        if isa == "PBXVariantGroup" || isa == "XCVersionGroup" {
            // Variant groups (.strings, etc.) and Core Data model versions: the children are the real files
            for child in object["children"] as? [String] ?? [] {
                if let path = paths[child] { files.append(path) }
            }
            return
        }
        guard let path = paths[ref] else { return }
        if object["lastKnownFileType"] as? String == "folder" || isa == "PBXFileSystemSynchronizedRootGroup" {
            directories.append(path)
        } else if (path as NSString).pathExtension == "xcassets" || (path as NSString).pathExtension == "bundle" {
            // Asset catalogs are directories; the files inside are what change.
            directories.append(path)
        } else {
            files.append(path)
        }
    }

    /// Walks the group tree from mainGroup and computes each file and group path relative to the repository.
    private static func resolvePaths(
        objects: [String: [String: Any]],
        mainGroup: String?,
        projectDir: String
    ) -> [String: String] {
        var result: [String: String] = [:]

        func visit(_ id: String, parentPath: String) {
            guard let object = objects[id] else { return }
            let sourceTree = object["sourceTree"] as? String ?? "<group>"
            let path = object["path"] as? String

            let resolved: String?
            switch sourceTree {
            case "<group>":
                resolved = path.map { PathUtil.join(parentPath, $0) } ?? parentPath
            case "SOURCE_ROOT":
                resolved = path.map { PathUtil.join(projectDir, $0) } ?? projectDir
            case "<absolute>":
                resolved = path
            default:
                // Paths under BUILT_PRODUCTS_DIR, SDKROOT, etc. are not repository files.
                resolved = nil
            }
            guard let resolved else { return }
            result[id] = resolved

            for child in object["children"] as? [String] ?? [] {
                visit(child, parentPath: resolved)
            }
        }

        if let mainGroup { visit(mainGroup, parentPath: projectDir) }
        return result
    }

    private static func settingFiles(
        target: [String: Any],
        objects: [String: [String: Any]],
        projectDir: String
    ) -> [String] {
        guard let listID = target["buildConfigurationList"] as? String,
              let configs = objects[listID]?["buildConfigurations"] as? [String]
        else { return [] }
        var files: Set<String> = []
        for configID in configs {
            let settings = objects[configID]?["buildSettings"] as? [String: Any] ?? [:]
            for key in ["INFOPLIST_FILE", "CODE_SIGN_ENTITLEMENTS"] {
                guard var value = settings[key] as? String, !value.isEmpty else { continue }
                for prefix in ["$(SRCROOT)/", "${SRCROOT}/", "$(PROJECT_DIR)/", "${PROJECT_DIR}/"] where value.hasPrefix(prefix) {
                    value = String(value.dropFirst(prefix.count))
                }
                if value.contains("$") { continue }
                files.insert(PathUtil.join(projectDir, value))
            }
        }
        return files.sorted()
    }
}
