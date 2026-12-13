import Foundation
import XcopeKit

let version = "0.1.0"

let usage = """
Usage: xcope (--test-plan <path> | --scheme <name|path>)... (--xcode-cloud | --base <ref>) [options]

  --test-plan <path>     .xctestplan to remove unaffected test targets from (repeatable)
  --scheme <name|path>   Scheme to remove unaffected testables from. Also turns off buildForTesting
                         for unaffected build entries, and handles test plans the scheme references (repeatable)

  --xcode-cloud          Take base/head from Xcode Cloud variables (CI_PULL_REQUEST_TARGET_COMMIT, ...).
                         Outside a pull request build, or on any error, edits nothing and exits 0 (= full run).
  --base <ref>           Commit or branch to compare against
  --head <ref>           Defaults to HEAD
  --root <path>          Repository root. Defaults to the git root of the current folder
  --changed-files <file> Read changed paths (one per line) from a file instead of git diff ("-" for stdin)
  --dry-run              Print the result without editing anything
  --json                 Print the result as JSON
  --version              Print the version
"""

struct Options {
    var testPlans: [String] = []
    var schemes: [String] = []
    var xcodeCloud = false
    var base: String?
    var head = "HEAD"
    var root: String?
    var changedFilesPath: String?
    var dryRun = false
    var json = false
}

func parse(_ arguments: [String]) -> Options? {
    var options = Options()
    var iterator = arguments.makeIterator()
    while let argument = iterator.next() {
        switch argument {
        case "--test-plan": guard let v = iterator.next() else { return nil }; options.testPlans.append(v)
        case "--scheme": guard let v = iterator.next() else { return nil }; options.schemes.append(v)
        case "--xcode-cloud": options.xcodeCloud = true
        case "--base": guard let v = iterator.next() else { return nil }; options.base = v
        case "--head": guard let v = iterator.next() else { return nil }; options.head = v
        case "--root": guard let v = iterator.next() else { return nil }; options.root = v
        case "--changed-files": guard let v = iterator.next() else { return nil }; options.changedFilesPath = v
        case "--dry-run": options.dryRun = true
        case "--json": options.json = true
        case "-h", "--help": return nil
        case "--version": print(version); exit(0)
        default:
            FileHandle.standardError.write(Data("Unknown option: \(argument)\n".utf8))
            return nil
        }
    }
    return options
}

func log(_ message: String) {
    FileHandle.standardError.write(Data("[xcope] \(message)\n".utf8))
}

func resolveRoot(_ options: Options, cloud: XcodeCloudEnvironment) throws -> URL {
    if let root = options.root { return URL(fileURLWithPath: root).standardizedFileURL }
    if options.xcodeCloud, let path = cloud.repositoryPath { return URL(fileURLWithPath: path) }
    let cwd = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
    let output = Pipe()
    let process = Process()
    process.executableURL = URL(fileURLWithPath: "/usr/bin/env")
    process.arguments = ["git", "rev-parse", "--show-toplevel"]
    process.currentDirectoryURL = cwd
    process.standardOutput = output
    try process.run()
    process.waitUntilExit()
    let path = String(decoding: output.fileHandleForReading.readDataToEndOfFile(), as: UTF8.self)
        .trimmingCharacters(in: .whitespacesAndNewlines)
    return path.isEmpty ? cwd : URL(fileURLWithPath: path)
}

/// For a scheme name, finds `<name>.xcscheme` in the repository, preferring shared schemes (xcshareddata).
func resolveScheme(_ value: String, root: URL) -> String {
    if value.hasSuffix(".xcscheme") { return relativePlanPath(value, root: root) }
    let skipped: Set<String> = [".git", ".build", "DerivedData", "SourcePackages", "Pods", "Carthage", "node_modules"]
    var found: [String] = []
    if let enumerator = FileManager.default.enumerator(at: root, includingPropertiesForKeys: [.isDirectoryKey]) {
        for case let url as URL in enumerator {
            if skipped.contains(url.lastPathComponent) { enumerator.skipDescendants(); continue }
            if url.lastPathComponent == "\(value).xcscheme" {
                let rootPath = root.resolvingSymlinksInPath().path
                let full = url.resolvingSymlinksInPath().path
                found.append(full.hasPrefix(rootPath + "/") ? String(full.dropFirst(rootPath.count + 1)) : full)
            }
        }
    }
    return found.sorted { ($0.contains("xcshareddata") ? 0 : 1, $0.count) < ($1.contains("xcshareddata") ? 0 : 1, $1.count) }.first
        ?? value
}

/// Makes a test plan path relative to the repository root.
func relativePlanPath(_ path: String, root: URL) -> String {
    let absolute = path.hasPrefix("/")
        ? URL(fileURLWithPath: path)
        : URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent(path)
    if FileManager.default.fileExists(atPath: absolute.path) {
        let rootPath = root.resolvingSymlinksInPath().path
        let full = absolute.standardizedFileURL.resolvingSymlinksInPath().path
        if full.hasPrefix(rootPath + "/") { return String(full.dropFirst(rootPath.count + 1)) }
    }
    return path
}

guard let options = parse(Array(CommandLine.arguments.dropFirst())),
      !(options.testPlans.isEmpty && options.schemes.isEmpty),
      options.xcodeCloud || options.base != nil
else {
    print(usage)
    exit(2)
}

let cloud = XcodeCloudEnvironment()

do {
    let root = try resolveRoot(options, cloud: cloud)
    var base = options.base
    var head = options.head

    if options.xcodeCloud {
        guard cloud.isPullRequest else {
            log("Not a pull request build. Running the full test suite.")
            exit(0)
        }
        guard cloud.ensureBaseCommit(in: root) else {
            log("Could not fetch base commit \(cloud.pullRequestTargetCommit ?? "?"). Running the full test suite.")
            exit(0)
        }
        base = cloud.pullRequestTargetCommit
        head = cloud.pullRequestSourceCommit ?? "HEAD"
    }

    var changedFiles: [String]?
    if let path = options.changedFilesPath {
        let text = path == "-"
            ? String(decoding: FileHandle.standardInput.readDataToEndOfFile(), as: UTF8.self)
            : try String(contentsOfFile: path, encoding: .utf8)
        changedFiles = text.split(separator: "\n").map(String.init).filter { !$0.isEmpty }
    }

    let request = AnalysisRequest(
        root: root,
        base: base ?? "HEAD",
        head: head,
        testPlans: options.testPlans.map { relativePlanPath($0, root: root) },
        schemes: options.schemes.map { resolveScheme($0, root: root) },
        dryRun: options.dryRun,
        changedFiles: changedFiles
    )
    let result = try Analyzer.run(request)
    print(options.json ? try Report.json(result) : Report.text(result))
} catch {
    log("Error: \(error)")
    if options.xcodeCloud {
        // Never break a CI build because of this tool. Nothing was edited, so everything runs.
        log("Leaving schemes and test plans unchanged. Running the full test suite.")
        exit(0)
    }
    exit(1)
}
