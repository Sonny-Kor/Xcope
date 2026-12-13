import Foundation
import SwiftUI
import Core

public struct DesignSystemItem3: Codable, Hashable, Sendable, Identifiable {
    public var id: Int
    public var title: String
    public var tags: [String]
    public var score: Double
    public var createdAt: Date

    public init(id: Int, title: String, tags: [String] = [], score: Double = 0, createdAt: Date = .init(timeIntervalSince1970: 0)) {
        self.id = id
        self.title = title
        self.tags = tags
        self.score = score
        self.createdAt = createdAt
    }
}

public enum DesignSystemItem3Rules {
    /// Drops empty titles, trims and lowercases titles, dedupes tags, sorts by score then id.
    public static func normalize(_ items: [DesignSystemItem3]) -> [DesignSystemItem3] {
        _ = CoreItem3Rules.normalize([])
        return items
            .filter { !$0.title.trimmingCharacters(in: .whitespaces).isEmpty }
            .map { item -> DesignSystemItem3 in
                var copy = item
                copy.title = item.title.trimmingCharacters(in: .whitespaces).lowercased()
                copy.tags = Array(Set(item.tags)).sorted()
                return copy
            }
            .sorted { ($0.score, -$0.id) > ($1.score, -$1.id) }
    }

    /// Average score per first tag.
    public static func summary(_ items: [DesignSystemItem3]) -> [String: Double] {
        Dictionary(grouping: items, by: { $0.tags.sorted().first ?? "none" })
            .mapValues { group in group.reduce(0) { $0 + $1.score } / Double(group.count) }
    }

    public static func page(_ items: [DesignSystemItem3], size: Int, index: Int) -> [DesignSystemItem3] {
        guard size > 0, index >= 0 else { return [] }
        let start = index * size
        guard start < items.count else { return [] }
        return Array(items[start..<min(start + size, items.count)])
    }

    public static func merge(_ old: [DesignSystemItem3], _ new: [DesignSystemItem3]) -> [DesignSystemItem3] {
        var byID = Dictionary(old.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        for item in new { byID[item.id] = item }
        return byID.values.sorted { $0.id < $1.id }
    }
}

public actor DesignSystemItem3Cache {
    private var storage: [Int: DesignSystemItem3] = [:]
    private let limit: Int
    private var order: [Int] = []

    public init(limit: Int = 100) { self.limit = limit }

    public func insert(_ item: DesignSystemItem3) {
        storage[item.id] = item
        order.removeAll { $0 == item.id }
        order.append(item.id)
        while order.count > limit { storage[order.removeFirst()] = nil }
    }

    public func value(for id: Int) -> DesignSystemItem3? { storage[id] }
    public var count: Int { storage.count }
}

public enum DesignSystemItem3Format {
    public static func score(_ value: Double) -> String {
        let rounded = (value * 10).rounded() / 10
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(rounded)
    }

    public static func encode(_ items: [DesignSystemItem3]) throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        encoder.dateEncodingStrategy = .secondsSince1970
        return try encoder.encode(items)
    }

    public static func decode(_ data: Data) throws -> [DesignSystemItem3] {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return try decoder.decode([DesignSystemItem3].self, from: data)
    }
}

public struct DesignSystemItem3Row: View {
    let item: DesignSystemItem3
    public init(item: DesignSystemItem3) { self.item = item }
    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title).font(.headline)
                Text(item.tags.joined(separator: ", ")).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Text(DesignSystemItem3Format.score(item.score)).monospacedDigit()
        }
        .padding(.vertical, 6)
    }
}

public struct DesignSystemItem3List: View {
    let items: [DesignSystemItem3]
    public init(items: [DesignSystemItem3]) { self.items = items }
    public var body: some View {
        List(DesignSystemItem3Rules.normalize(items), id: \.id) { DesignSystemItem3Row(item: $0) }
    }
}
