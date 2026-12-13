import XCTest
@testable import Feature

final class FeatureGeneratedTests0: XCTestCase {
    func testFeatureItem0Normalize() {
        let items = [FeatureItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem0(id: 2, title: " ", score: 9), FeatureItem0(id: 3, title: "A", score: 2)]
        let result = FeatureItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem0SummaryAndPage() {
        let items = (0..<10).map { FeatureItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem0MergeAndCodable() throws {
        let merged = FeatureItem0Rules.merge([FeatureItem0(id: 1, title: "old")], [FeatureItem0(id: 1, title: "new"), FeatureItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem0Format.decode(FeatureItem0Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem0Format.score(2.0), "2")
    }

    func testFeatureItem0Cache() async {
        let cache = FeatureItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem1Normalize() {
        let items = [FeatureItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem1(id: 2, title: " ", score: 9), FeatureItem1(id: 3, title: "A", score: 2)]
        let result = FeatureItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem1SummaryAndPage() {
        let items = (0..<10).map { FeatureItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem1MergeAndCodable() throws {
        let merged = FeatureItem1Rules.merge([FeatureItem1(id: 1, title: "old")], [FeatureItem1(id: 1, title: "new"), FeatureItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem1Format.decode(FeatureItem1Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem1Format.score(2.0), "2")
    }

    func testFeatureItem1Cache() async {
        let cache = FeatureItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem2Normalize() {
        let items = [FeatureItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem2(id: 2, title: " ", score: 9), FeatureItem2(id: 3, title: "A", score: 2)]
        let result = FeatureItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem2SummaryAndPage() {
        let items = (0..<10).map { FeatureItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem2MergeAndCodable() throws {
        let merged = FeatureItem2Rules.merge([FeatureItem2(id: 1, title: "old")], [FeatureItem2(id: 1, title: "new"), FeatureItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem2Format.decode(FeatureItem2Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem2Format.score(2.0), "2")
    }

    func testFeatureItem2Cache() async {
        let cache = FeatureItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem3Normalize() {
        let items = [FeatureItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem3(id: 2, title: " ", score: 9), FeatureItem3(id: 3, title: "A", score: 2)]
        let result = FeatureItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem3SummaryAndPage() {
        let items = (0..<10).map { FeatureItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem3MergeAndCodable() throws {
        let merged = FeatureItem3Rules.merge([FeatureItem3(id: 1, title: "old")], [FeatureItem3(id: 1, title: "new"), FeatureItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem3Format.decode(FeatureItem3Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem3Format.score(2.0), "2")
    }

    func testFeatureItem3Cache() async {
        let cache = FeatureItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem4Normalize() {
        let items = [FeatureItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem4(id: 2, title: " ", score: 9), FeatureItem4(id: 3, title: "A", score: 2)]
        let result = FeatureItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem4SummaryAndPage() {
        let items = (0..<10).map { FeatureItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem4MergeAndCodable() throws {
        let merged = FeatureItem4Rules.merge([FeatureItem4(id: 1, title: "old")], [FeatureItem4(id: 1, title: "new"), FeatureItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem4Format.decode(FeatureItem4Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem4Format.score(2.0), "2")
    }

    func testFeatureItem4Cache() async {
        let cache = FeatureItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem5Normalize() {
        let items = [FeatureItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem5(id: 2, title: " ", score: 9), FeatureItem5(id: 3, title: "A", score: 2)]
        let result = FeatureItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem5SummaryAndPage() {
        let items = (0..<10).map { FeatureItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem5MergeAndCodable() throws {
        let merged = FeatureItem5Rules.merge([FeatureItem5(id: 1, title: "old")], [FeatureItem5(id: 1, title: "new"), FeatureItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem5Format.decode(FeatureItem5Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem5Format.score(2.0), "2")
    }

    func testFeatureItem5Cache() async {
        let cache = FeatureItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
