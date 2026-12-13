#!/usr/bin/env python3
"""Fills the example modules with realistic amounts of code and tests.

The examples exist to show what Xcope skips, so each module needs enough code that
building and testing it takes real time. Every module gets the same generated shape:
models, rules, a cache, a formatter, and (for feature modules) SwiftUI views, plus
unit tests that exercise them. Run from the repository root, then `tuist generate`
in each example.

    python3 Scripts/fill-example-modules.py
"""
import os, shutil

FILES_PER_MODULE = 24
TEST_FILES_PER_MODULE = 4

def source(module, i, deps, ui):
    T = f"{module}Item{i}"
    dep_use = "\n".join(f"        _ = {d}Item{i % FILES_PER_MODULE}Rules.normalize([])" for d in deps)
    view = f'''
public struct {T}Row: View {{
    let item: {T}
    public init(item: {T}) {{ self.item = item }}
    public var body: some View {{
        HStack(alignment: .firstTextBaseline, spacing: 12) {{
            VStack(alignment: .leading, spacing: 4) {{
                Text(item.title).font(.headline)
                Text(item.tags.joined(separator: ", ")).font(.caption).foregroundStyle(.secondary)
            }}
            Spacer()
            Text({T}Format.score(item.score)).monospacedDigit()
        }}
        .padding(.vertical, 6)
    }}
}}

public struct {T}List: View {{
    let items: [{T}]
    public init(items: [{T}]) {{ self.items = items }}
    public var body: some View {{
        List({T}Rules.normalize(items), id: \\.id) {{ {T}Row(item: $0) }}
    }}
}}
''' if ui else ""
    return f'''import Foundation
{"import SwiftUI" if ui else ""}
{"".join(f"import {d}" + chr(10) for d in deps)}
public struct {T}: Codable, Hashable, Sendable, Identifiable {{
    public var id: Int
    public var title: String
    public var tags: [String]
    public var score: Double
    public var createdAt: Date

    public init(id: Int, title: String, tags: [String] = [], score: Double = 0, createdAt: Date = .init(timeIntervalSince1970: 0)) {{
        self.id = id
        self.title = title
        self.tags = tags
        self.score = score
        self.createdAt = createdAt
    }}
}}

public enum {T}Rules {{
    /// Drops empty titles, trims and lowercases titles, dedupes tags, sorts by score then id.
    public static func normalize(_ items: [{T}]) -> [{T}] {{
{dep_use}
        return items
            .filter {{ !$0.title.trimmingCharacters(in: .whitespaces).isEmpty }}
            .map {{ item -> {T} in
                var copy = item
                copy.title = item.title.trimmingCharacters(in: .whitespaces).lowercased()
                copy.tags = Array(Set(item.tags)).sorted()
                return copy
            }}
            .sorted {{ ($0.score, -$0.id) > ($1.score, -$1.id) }}
    }}

    /// Average score per first tag.
    public static func summary(_ items: [{T}]) -> [String: Double] {{
        Dictionary(grouping: items, by: {{ $0.tags.sorted().first ?? "none" }})
            .mapValues {{ group in group.reduce(0) {{ $0 + $1.score }} / Double(group.count) }}
    }}

    public static func page(_ items: [{T}], size: Int, index: Int) -> [{T}] {{
        guard size > 0, index >= 0 else {{ return [] }}
        let start = index * size
        guard start < items.count else {{ return [] }}
        return Array(items[start..<min(start + size, items.count)])
    }}

    public static func merge(_ old: [{T}], _ new: [{T}]) -> [{T}] {{
        var byID = Dictionary(old.map {{ ($0.id, $0) }}, uniquingKeysWith: {{ a, _ in a }})
        for item in new {{ byID[item.id] = item }}
        return byID.values.sorted {{ $0.id < $1.id }}
    }}
}}

public actor {T}Cache {{
    private var storage: [Int: {T}] = [:]
    private let limit: Int
    private var order: [Int] = []

    public init(limit: Int = 100) {{ self.limit = limit }}

    public func insert(_ item: {T}) {{
        storage[item.id] = item
        order.removeAll {{ $0 == item.id }}
        order.append(item.id)
        while order.count > limit {{ storage[order.removeFirst()] = nil }}
    }}

    public func value(for id: Int) -> {T}? {{ storage[id] }}
    public var count: Int {{ storage.count }}
}}

public enum {T}Format {{
    public static func score(_ value: Double) -> String {{
        let rounded = (value * 10).rounded() / 10
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(rounded)
    }}

    public static func encode(_ items: [{T}]) throws -> Data {{
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        encoder.dateEncodingStrategy = .secondsSince1970
        return try encoder.encode(items)
    }}

    public static func decode(_ data: Data) throws -> [{T}] {{
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return try decoder.decode([{T}].self, from: data)
    }}
}}
{view}'''

def test(module, k):
    cases = []
    for i in range(k * FILES_PER_MODULE // TEST_FILES_PER_MODULE, (k + 1) * FILES_PER_MODULE // TEST_FILES_PER_MODULE):
        T = f"{module}Item{i}"
        cases.append(f'''
    func test{T}Normalize() {{
        let items = [{T}(id: 1, title: "  B ", tags: ["x", "x"], score: 1), {T}(id: 2, title: " ", score: 9), {T}(id: 3, title: "A", score: 2)]
        let result = {T}Rules.normalize(items)
        XCTAssertEqual(result.map(\\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }}

    func test{T}SummaryAndPage() {{
        let items = (0..<10).map {{ {T}(id: $0, title: "t\\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }}
        XCTAssertEqual({T}Rules.summary(items)["even"], 4)
        XCTAssertEqual({T}Rules.page(items, size: 4, index: 2).map(\\.id), [8, 9])
        XCTAssertTrue({T}Rules.page(items, size: 4, index: 3).isEmpty)
    }}

    func test{T}MergeAndCodable() throws {{
        let merged = {T}Rules.merge([{T}(id: 1, title: "old")], [{T}(id: 1, title: "new"), {T}(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\\.title), ["new", "two"])
        XCTAssertEqual(try {T}Format.decode({T}Format.encode(merged)), merged)
        XCTAssertEqual({T}Format.score(2.0), "2")
    }}

    func test{T}Cache() async {{
        let cache = {T}Cache(limit: 2)
        for id in 1...3 {{ await cache.insert({T}(id: id, title: "\\(id)")) }}
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }}
''')
    return f'''import XCTest
@testable import {module}

final class {module}GeneratedTests{k}: XCTestCase {{{"".join(cases)}}}
'''

def fill(src_dir, test_dir, module, deps, ui):
    gen_src = os.path.join(src_dir, "Generated"); gen_test = os.path.join(test_dir, "Generated")
    for d in (gen_src, gen_test):
        shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
    for i in range(FILES_PER_MODULE):
        open(os.path.join(gen_src, f"{module}Item{i}.swift"), "w").write(source(module, i, deps, ui))
    for k in range(TEST_FILES_PER_MODULE):
        open(os.path.join(gen_test, f"{module}GeneratedTests{k}.swift"), "w").write(test(module, k))

linear = {"Feature": ["Domain"], "Domain": ["Data"], "Data": ["Core"], "Core": []}
for m, deps in linear.items():
    fill(f"Examples/LinearChain/Modules/{m}/Sources", f"Examples/LinearChain/Modules/{m}/Tests", m, deps, m == "Feature")

multi = {"Core": [], "Networking": ["Core"], "DesignSystem": ["Core"], "Domain": ["Core"],
         "FeatureHome": ["Domain", "DesignSystem"], "FeatureProfile": ["Domain", "DesignSystem", "Networking"],
         "FeatureSettings": ["DesignSystem"]}
for m, deps in multi.items():
    fill(f"Examples/MultiFeature/Projects/{m}/Sources", f"Examples/MultiFeature/Projects/{m}/Tests", m, deps,
         m.startswith("Feature") or m == "DesignSystem")
print("done")
