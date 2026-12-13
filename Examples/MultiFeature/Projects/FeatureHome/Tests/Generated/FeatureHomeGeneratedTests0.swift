import XCTest
@testable import FeatureHome

final class FeatureHomeGeneratedTests0: XCTestCase {
    func testFeatureHomeItem0Normalize() {
        let items = [FeatureHomeItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem0(id: 2, title: " ", score: 9), FeatureHomeItem0(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem0SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem0MergeAndCodable() throws {
        let merged = FeatureHomeItem0Rules.merge([FeatureHomeItem0(id: 1, title: "old")], [FeatureHomeItem0(id: 1, title: "new"), FeatureHomeItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem0Format.decode(FeatureHomeItem0Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem0Format.score(2.0), "2")
    }

    func testFeatureHomeItem0Cache() async {
        let cache = FeatureHomeItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem1Normalize() {
        let items = [FeatureHomeItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem1(id: 2, title: " ", score: 9), FeatureHomeItem1(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem1SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem1MergeAndCodable() throws {
        let merged = FeatureHomeItem1Rules.merge([FeatureHomeItem1(id: 1, title: "old")], [FeatureHomeItem1(id: 1, title: "new"), FeatureHomeItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem1Format.decode(FeatureHomeItem1Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem1Format.score(2.0), "2")
    }

    func testFeatureHomeItem1Cache() async {
        let cache = FeatureHomeItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem2Normalize() {
        let items = [FeatureHomeItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem2(id: 2, title: " ", score: 9), FeatureHomeItem2(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem2SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem2MergeAndCodable() throws {
        let merged = FeatureHomeItem2Rules.merge([FeatureHomeItem2(id: 1, title: "old")], [FeatureHomeItem2(id: 1, title: "new"), FeatureHomeItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem2Format.decode(FeatureHomeItem2Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem2Format.score(2.0), "2")
    }

    func testFeatureHomeItem2Cache() async {
        let cache = FeatureHomeItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem3Normalize() {
        let items = [FeatureHomeItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem3(id: 2, title: " ", score: 9), FeatureHomeItem3(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem3SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem3MergeAndCodable() throws {
        let merged = FeatureHomeItem3Rules.merge([FeatureHomeItem3(id: 1, title: "old")], [FeatureHomeItem3(id: 1, title: "new"), FeatureHomeItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem3Format.decode(FeatureHomeItem3Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem3Format.score(2.0), "2")
    }

    func testFeatureHomeItem3Cache() async {
        let cache = FeatureHomeItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem4Normalize() {
        let items = [FeatureHomeItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem4(id: 2, title: " ", score: 9), FeatureHomeItem4(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem4SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem4MergeAndCodable() throws {
        let merged = FeatureHomeItem4Rules.merge([FeatureHomeItem4(id: 1, title: "old")], [FeatureHomeItem4(id: 1, title: "new"), FeatureHomeItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem4Format.decode(FeatureHomeItem4Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem4Format.score(2.0), "2")
    }

    func testFeatureHomeItem4Cache() async {
        let cache = FeatureHomeItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem5Normalize() {
        let items = [FeatureHomeItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem5(id: 2, title: " ", score: 9), FeatureHomeItem5(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem5SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem5MergeAndCodable() throws {
        let merged = FeatureHomeItem5Rules.merge([FeatureHomeItem5(id: 1, title: "old")], [FeatureHomeItem5(id: 1, title: "new"), FeatureHomeItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem5Format.decode(FeatureHomeItem5Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem5Format.score(2.0), "2")
    }

    func testFeatureHomeItem5Cache() async {
        let cache = FeatureHomeItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
