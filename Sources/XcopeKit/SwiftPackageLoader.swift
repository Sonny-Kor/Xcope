import Foundation

/// Reads local packages with `swift package dump-package`.
/// It does not resolve dependencies, so it is fast and needs no network.
struct SwiftPackage {
    struct Target {
        let name: String
        let isTest: Bool
        /// Source path relative to the package directory
        let path: String
        let localTargets: [String]
        /// (product, package identity or nil)
        let products: [(name: String, package: String?)]
        /// A name that may be a target in the same package or a product of a dependency
        let byName: [String]
    }

    /// Package directory relative to the repository root
    let directory: String
    let targets: [Target]
    /// Product name → targets that make up the product
    let products: [String: [String]]
    /// Local package dependencies: identity → directory relative to the repository root
    let localDependencies: [String: String]

    var identity: String { (directory as NSString).lastPathComponent.lowercased() }
}

enum SwiftPackageLoader {
    static func load(packageDirectory: String, root: URL) throws -> SwiftPackage {
        let absolute = root.appendingPathComponent(packageDirectory)
        let json = try Shell.run(["swift", "package", "dump-package", "--package-path", absolute.path])
        guard let object = try JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any] else {
            throw LoaderError.invalidManifest(packageDirectory)
        }

        var localDependencies: [String: String] = [:]
        for dependency in object["dependencies"] as? [[String: Any]] ?? [] {
            guard let fileSystem = (dependency["fileSystem"] as? [[String: Any]])?.first,
                  let identity = fileSystem["identity"] as? String,
                  let path = fileSystem["path"] as? String
            else { continue }
            localDependencies[identity.lowercased()] = PathUtil.relative(path, to: root)
        }

        var products: [String: [String]] = [:]
        for product in object["products"] as? [[String: Any]] ?? [] {
            guard let name = product["name"] as? String else { continue }
            products[name] = product["targets"] as? [String] ?? []
        }

        var targets: [SwiftPackage.Target] = []
        for target in object["targets"] as? [[String: Any]] ?? [] {
            guard let name = target["name"] as? String else { continue }
            let type = target["type"] as? String ?? "regular"
            let isTest = type == "test"
            let path = (target["path"] as? String)
                ?? defaultPath(for: name, isTest: isTest, type: type, in: absolute)

            var localTargets: [String] = []
            var productDeps: [(String, String?)] = []
            var byName: [String] = []
            for dependency in target["dependencies"] as? [[String: Any]] ?? [] {
                if let values = dependency["target"] as? [Any], let n = values.first as? String {
                    localTargets.append(n)
                } else if let values = dependency["product"] as? [Any], let n = values.first as? String {
                    let package = values.count > 1 ? values[1] as? String : nil
                    productDeps.append((n, package?.lowercased()))
                } else if let values = dependency["byName"] as? [Any], let n = values.first as? String {
                    byName.append(n)
                }
            }

            targets.append(.init(
                name: name, isTest: isTest, path: path,
                localTargets: localTargets, products: productDeps, byName: byName
            ))
        }

        return SwiftPackage(
            directory: packageDirectory,
            targets: targets,
            products: products,
            localDependencies: localDependencies
        )
    }

    /// Default locations SwiftPM uses when a target omits `path`.
    private static func defaultPath(for name: String, isTest: Bool, type: String, in package: URL) -> String {
        let candidates: [String]
        if isTest {
            candidates = ["Tests", "Sources", "Source", "src", "srcs"]
        } else if type == "plugin" {
            candidates = ["Plugins"]
        } else if type == "macro" || type == "executable" || type == "regular" || type == "system" {
            candidates = ["Sources", "Source", "src", "srcs"]
        } else {
            candidates = ["Sources"]
        }
        for base in candidates {
            let candidate = "\(base)/\(name)"
            if FileManager.default.fileExists(atPath: package.appendingPathComponent(candidate).path) {
                return candidate
            }
        }
        return "\(candidates[0])/\(name)"
    }
}

enum LoaderError: Error, CustomStringConvertible {
    case invalidManifest(String)
    case invalidProject(String)
    case invalidTestPlan(String)

    var description: String {
        switch self {
        case .invalidManifest(let p): return "Could not read Package.swift: \(p)"
        case .invalidProject(let p): return "Could not read project.pbxproj: \(p)"
        case .invalidTestPlan(let p): return "Could not read test plan: \(p)"
        }
    }
}

enum PathUtil {
    /// Makes an absolute path relative to root. Paths outside root are returned unchanged.
    static func relative(_ path: String, to root: URL) -> String {
        let rootPath = root.standardizedFileURL.resolvingSymlinksInPath().path
        let target = URL(fileURLWithPath: path).standardizedFileURL.resolvingSymlinksInPath().path
        if target == rootPath { return "" }
        if target.hasPrefix(rootPath + "/") { return String(target.dropFirst(rootPath.count + 1)) }
        return target
    }

    /// Normalizes relative paths such as `a/b` + `../c`.
    static func join(_ base: String, _ component: String) -> String {
        if component.hasPrefix("/") { return normalize(component) }
        if base.isEmpty { return normalize(component) }
        return normalize(base + "/" + component)
    }

    static func normalize(_ path: String) -> String {
        var parts: [String] = []
        for part in path.split(separator: "/", omittingEmptySubsequences: true) {
            if part == "." { continue }
            if part == "..", let last = parts.last, last != ".." { parts.removeLast(); continue }
            parts.append(String(part))
        }
        return (path.hasPrefix("/") ? "/" : "") + parts.joined(separator: "/")
    }

    static func parent(_ path: String) -> String {
        guard let index = path.lastIndex(of: "/") else { return "" }
        return String(path[..<index])
    }
}
