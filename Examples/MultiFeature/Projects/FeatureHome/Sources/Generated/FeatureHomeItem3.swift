import Foundation
import SwiftUI
import Domain
import DesignSystem

public struct FeatureHomeItem3: Codable, Hashable, Sendable, Identifiable {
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

public enum FeatureHomeItem3Rules {
    /// Drops empty titles, trims and lowercases titles, dedupes tags, sorts by score then id.
    public static func normalize(_ items: [FeatureHomeItem3]) -> [FeatureHomeItem3] {
        _ = DomainItem3Rules.normalize([])
        _ = DesignSystemItem3Rules.normalize([])
        return items
            .filter { !$0.title.trimmingCharacters(in: .whitespaces).isEmpty }
            .map { item -> FeatureHomeItem3 in
                var copy = item
                copy.title = item.title.trimmingCharacters(in: .whitespaces).lowercased()
                copy.tags = Array(Set(item.tags)).sorted()
                return copy
            }
            .sorted { ($0.score, -$0.id) > ($1.score, -$1.id) }
    }

    /// Average score per first tag.
    public static func summary(_ items: [FeatureHomeItem3]) -> [String: Double] {
        Dictionary(grouping: items, by: { $0.tags.sorted().first ?? "none" })
            .mapValues { group in group.reduce(0) { $0 + $1.score } / Double(group.count) }
    }

    public static func page(_ items: [FeatureHomeItem3], size: Int, index: Int) -> [FeatureHomeItem3] {
        guard size > 0, index >= 0 else { return [] }
        let start = index * size
        guard start < items.count else { return [] }
        return Array(items[start..<min(start + size, items.count)])
    }

    public static func merge(_ old: [FeatureHomeItem3], _ new: [FeatureHomeItem3]) -> [FeatureHomeItem3] {
        var byID = Dictionary(old.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        for item in new { byID[item.id] = item }
        return byID.values.sorted { $0.id < $1.id }
    }
}

public actor FeatureHomeItem3Cache {
    private var storage: [Int: FeatureHomeItem3] = [:]
    private let limit: Int
    private var order: [Int] = []

    public init(limit: Int = 100) { self.limit = limit }

    public func insert(_ item: FeatureHomeItem3) {
        storage[item.id] = item
        order.removeAll { $0 == item.id }
        order.append(item.id)
        while order.count > limit { storage[order.removeFirst()] = nil }
    }

    public func value(for id: Int) -> FeatureHomeItem3? { storage[id] }
    public var count: Int { storage.count }
}

public enum FeatureHomeItem3Format {
    public static func score(_ value: Double) -> String {
        let rounded = (value * 10).rounded() / 10
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(rounded)
    }

    public static func encode(_ items: [FeatureHomeItem3]) throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        encoder.dateEncodingStrategy = .secondsSince1970
        return try encoder.encode(items)
    }

    public static func decode(_ data: Data) throws -> [FeatureHomeItem3] {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return try decoder.decode([FeatureHomeItem3].self, from: data)
    }
}

public struct FeatureHomeItem3Row: View {
    let item: FeatureHomeItem3
    public init(item: FeatureHomeItem3) { self.item = item }
    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title).font(.headline)
                Text(item.tags.joined(separator: ", ")).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Text(FeatureHomeItem3Format.score(item.score)).monospacedDigit()
        }
        .padding(.vertical, 6)
    }
}

public struct FeatureHomeItem3List: View {
    let items: [FeatureHomeItem3]
    public init(items: [FeatureHomeItem3]) { self.items = items }
    public var body: some View {
        List(FeatureHomeItem3Rules.normalize(items), id: \.id) { FeatureHomeItem3Row(item: $0) }
    }
}
