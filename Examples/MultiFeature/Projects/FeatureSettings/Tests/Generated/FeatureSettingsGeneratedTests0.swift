import XCTest
@testable import FeatureSettings

final class FeatureSettingsGeneratedTests0: XCTestCase {
    func testFeatureSettingsItem0Normalize() {
        let items = [FeatureSettingsItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem0(id: 2, title: " ", score: 9), FeatureSettingsItem0(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem0SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem0MergeAndCodable() throws {
        let merged = FeatureSettingsItem0Rules.merge([FeatureSettingsItem0(id: 1, title: "old")], [FeatureSettingsItem0(id: 1, title: "new"), FeatureSettingsItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem0Format.decode(FeatureSettingsItem0Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem0Format.score(2.0), "2")
    }

    func testFeatureSettingsItem0Cache() async {
        let cache = FeatureSettingsItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem1Normalize() {
        let items = [FeatureSettingsItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem1(id: 2, title: " ", score: 9), FeatureSettingsItem1(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem1SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem1MergeAndCodable() throws {
        let merged = FeatureSettingsItem1Rules.merge([FeatureSettingsItem1(id: 1, title: "old")], [FeatureSettingsItem1(id: 1, title: "new"), FeatureSettingsItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem1Format.decode(FeatureSettingsItem1Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem1Format.score(2.0), "2")
    }

    func testFeatureSettingsItem1Cache() async {
        let cache = FeatureSettingsItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem2Normalize() {
        let items = [FeatureSettingsItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem2(id: 2, title: " ", score: 9), FeatureSettingsItem2(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem2SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem2MergeAndCodable() throws {
        let merged = FeatureSettingsItem2Rules.merge([FeatureSettingsItem2(id: 1, title: "old")], [FeatureSettingsItem2(id: 1, title: "new"), FeatureSettingsItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem2Format.decode(FeatureSettingsItem2Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem2Format.score(2.0), "2")
    }

    func testFeatureSettingsItem2Cache() async {
        let cache = FeatureSettingsItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem3Normalize() {
        let items = [FeatureSettingsItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem3(id: 2, title: " ", score: 9), FeatureSettingsItem3(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem3SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem3MergeAndCodable() throws {
        let merged = FeatureSettingsItem3Rules.merge([FeatureSettingsItem3(id: 1, title: "old")], [FeatureSettingsItem3(id: 1, title: "new"), FeatureSettingsItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem3Format.decode(FeatureSettingsItem3Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem3Format.score(2.0), "2")
    }

    func testFeatureSettingsItem3Cache() async {
        let cache = FeatureSettingsItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem4Normalize() {
        let items = [FeatureSettingsItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem4(id: 2, title: " ", score: 9), FeatureSettingsItem4(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem4SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem4MergeAndCodable() throws {
        let merged = FeatureSettingsItem4Rules.merge([FeatureSettingsItem4(id: 1, title: "old")], [FeatureSettingsItem4(id: 1, title: "new"), FeatureSettingsItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem4Format.decode(FeatureSettingsItem4Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem4Format.score(2.0), "2")
    }

    func testFeatureSettingsItem4Cache() async {
        let cache = FeatureSettingsItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem5Normalize() {
        let items = [FeatureSettingsItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem5(id: 2, title: " ", score: 9), FeatureSettingsItem5(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem5SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem5MergeAndCodable() throws {
        let merged = FeatureSettingsItem5Rules.merge([FeatureSettingsItem5(id: 1, title: "old")], [FeatureSettingsItem5(id: 1, title: "new"), FeatureSettingsItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem5Format.decode(FeatureSettingsItem5Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem5Format.score(2.0), "2")
    }

    func testFeatureSettingsItem5Cache() async {
        let cache = FeatureSettingsItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
