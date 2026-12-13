import XCTest
@testable import FeatureProfile

final class FeatureProfileGeneratedTests0: XCTestCase {
    func testFeatureProfileItem0Normalize() {
        let items = [FeatureProfileItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem0(id: 2, title: " ", score: 9), FeatureProfileItem0(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem0SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem0MergeAndCodable() throws {
        let merged = FeatureProfileItem0Rules.merge([FeatureProfileItem0(id: 1, title: "old")], [FeatureProfileItem0(id: 1, title: "new"), FeatureProfileItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem0Format.decode(FeatureProfileItem0Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem0Format.score(2.0), "2")
    }

    func testFeatureProfileItem0Cache() async {
        let cache = FeatureProfileItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem1Normalize() {
        let items = [FeatureProfileItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem1(id: 2, title: " ", score: 9), FeatureProfileItem1(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem1SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem1MergeAndCodable() throws {
        let merged = FeatureProfileItem1Rules.merge([FeatureProfileItem1(id: 1, title: "old")], [FeatureProfileItem1(id: 1, title: "new"), FeatureProfileItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem1Format.decode(FeatureProfileItem1Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem1Format.score(2.0), "2")
    }

    func testFeatureProfileItem1Cache() async {
        let cache = FeatureProfileItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem2Normalize() {
        let items = [FeatureProfileItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem2(id: 2, title: " ", score: 9), FeatureProfileItem2(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem2SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem2MergeAndCodable() throws {
        let merged = FeatureProfileItem2Rules.merge([FeatureProfileItem2(id: 1, title: "old")], [FeatureProfileItem2(id: 1, title: "new"), FeatureProfileItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem2Format.decode(FeatureProfileItem2Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem2Format.score(2.0), "2")
    }

    func testFeatureProfileItem2Cache() async {
        let cache = FeatureProfileItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem3Normalize() {
        let items = [FeatureProfileItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem3(id: 2, title: " ", score: 9), FeatureProfileItem3(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem3SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem3MergeAndCodable() throws {
        let merged = FeatureProfileItem3Rules.merge([FeatureProfileItem3(id: 1, title: "old")], [FeatureProfileItem3(id: 1, title: "new"), FeatureProfileItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem3Format.decode(FeatureProfileItem3Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem3Format.score(2.0), "2")
    }

    func testFeatureProfileItem3Cache() async {
        let cache = FeatureProfileItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem4Normalize() {
        let items = [FeatureProfileItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem4(id: 2, title: " ", score: 9), FeatureProfileItem4(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem4SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem4MergeAndCodable() throws {
        let merged = FeatureProfileItem4Rules.merge([FeatureProfileItem4(id: 1, title: "old")], [FeatureProfileItem4(id: 1, title: "new"), FeatureProfileItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem4Format.decode(FeatureProfileItem4Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem4Format.score(2.0), "2")
    }

    func testFeatureProfileItem4Cache() async {
        let cache = FeatureProfileItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem5Normalize() {
        let items = [FeatureProfileItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem5(id: 2, title: " ", score: 9), FeatureProfileItem5(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem5SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem5MergeAndCodable() throws {
        let merged = FeatureProfileItem5Rules.merge([FeatureProfileItem5(id: 1, title: "old")], [FeatureProfileItem5(id: 1, title: "new"), FeatureProfileItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem5Format.decode(FeatureProfileItem5Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem5Format.score(2.0), "2")
    }

    func testFeatureProfileItem5Cache() async {
        let cache = FeatureProfileItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
