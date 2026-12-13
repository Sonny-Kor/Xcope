import Foundation
import SwiftUI
import DesignSystem

public struct FeatureSettingsItem8: Codable, Hashable, Sendable, Identifiable {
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

public enum FeatureSettingsItem8Rules {
    /// Drops empty titles, trims and lowercases titles, dedupes tags, sorts by score then id.
    public static func normalize(_ items: [FeatureSettingsItem8]) -> [FeatureSettingsItem8] {
        _ = DesignSystemItem8Rules.normalize([])
        return items
            .filter { !$0.title.trimmingCharacters(in: .whitespaces).isEmpty }
            .map { item -> FeatureSettingsItem8 in
                var copy = item
                copy.title = item.title.trimmingCharacters(in: .whitespaces).lowercased()
                copy.tags = Array(Set(item.tags)).sorted()
                return copy
            }
            .sorted { ($0.score, -$0.id) > ($1.score, -$1.id) }
    }

    /// Average score per first tag.
    public static func summary(_ items: [FeatureSettingsItem8]) -> [String: Double] {
        Dictionary(grouping: items, by: { $0.tags.sorted().first ?? "none" })
            .mapValues { group in group.reduce(0) { $0 + $1.score } / Double(group.count) }
    }

    public static func page(_ items: [FeatureSettingsItem8], size: Int, index: Int) -> [FeatureSettingsItem8] {
        guard size > 0, index >= 0 else { return [] }
        let start = index * size
        guard start < items.count else { return [] }
        return Array(items[start..<min(start + size, items.count)])
    }

    public static func merge(_ old: [FeatureSettingsItem8], _ new: [FeatureSettingsItem8]) -> [FeatureSettingsItem8] {
        var byID = Dictionary(old.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
        for item in new { byID[item.id] = item }
        return byID.values.sorted { $0.id < $1.id }
    }
}

public actor FeatureSettingsItem8Cache {
    private var storage: [Int: FeatureSettingsItem8] = [:]
    private let limit: Int
    private var order: [Int] = []

    public init(limit: Int = 100) { self.limit = limit }

    public func insert(_ item: FeatureSettingsItem8) {
        storage[item.id] = item
        order.removeAll { $0 == item.id }
        order.append(item.id)
        while order.count > limit { storage[order.removeFirst()] = nil }
    }

    public func value(for id: Int) -> FeatureSettingsItem8? { storage[id] }
    public var count: Int { storage.count }
}

public enum FeatureSettingsItem8Format {
    public static func score(_ value: Double) -> String {
        let rounded = (value * 10).rounded() / 10
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(rounded)
    }

    public static func encode(_ items: [FeatureSettingsItem8]) throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        encoder.dateEncodingStrategy = .secondsSince1970
        return try encoder.encode(items)
    }

    public static func decode(_ data: Data) throws -> [FeatureSettingsItem8] {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return try decoder.decode([FeatureSettingsItem8].self, from: data)
    }
}

public struct FeatureSettingsItem8Row: View {
    let item: FeatureSettingsItem8
    public init(item: FeatureSettingsItem8) { self.item = item }
    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title).font(.headline)
                Text(item.tags.joined(separator: ", ")).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Text(FeatureSettingsItem8Format.score(item.score)).monospacedDigit()
        }
        .padding(.vertical, 6)
    }
}

public struct FeatureSettingsItem8List: View {
    let items: [FeatureSettingsItem8]
    public init(items: [FeatureSettingsItem8]) { self.items = items }
    public var body: some View {
        List(FeatureSettingsItem8Rules.normalize(items), id: \.id) { FeatureSettingsItem8Row(item: $0) }
    }
}
