import Foundation

public struct ShellError: Error, CustomStringConvertible {
    public let command: [String]
    public let status: Int32
    public let stderr: String

    public var description: String {
        "Command failed (\(status)): \(command.joined(separator: " "))\n\(stderr)"
    }
}

enum Shell {
    /// Runs a command and returns its standard output. Throws on a non-zero exit status.
    @discardableResult
    static func run(_ arguments: [String], in directory: URL? = nil) throws -> String {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/env")
        process.arguments = arguments
        if let directory { process.currentDirectoryURL = directory }

        let out = Pipe()
        let err = Pipe()
        process.standardOutput = out
        process.standardError = err
        try process.run()

        // Read before waiting for exit so a full pipe buffer cannot block the process.
        let outData = out.fileHandleForReading.readDataToEndOfFile()
        let errData = err.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()

        guard process.terminationStatus == 0 else {
            throw ShellError(
                command: arguments,
                status: process.terminationStatus,
                stderr: String(decoding: errData, as: UTF8.self)
            )
        }
        return String(decoding: outData, as: UTF8.self)
    }
}
