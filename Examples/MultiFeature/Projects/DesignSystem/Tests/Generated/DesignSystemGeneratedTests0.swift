import XCTest
@testable import DesignSystem

final class DesignSystemGeneratedTests0: XCTestCase {
    func testDesignSystemItem0Normalize() {
        let items = [DesignSystemItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem0(id: 2, title: " ", score: 9), DesignSystemItem0(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem0SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem0MergeAndCodable() throws {
        let merged = DesignSystemItem0Rules.merge([DesignSystemItem0(id: 1, title: "old")], [DesignSystemItem0(id: 1, title: "new"), DesignSystemItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem0Format.decode(DesignSystemItem0Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem0Format.score(2.0), "2")
    }

    func testDesignSystemItem0Cache() async {
        let cache = DesignSystemItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem1Normalize() {
        let items = [DesignSystemItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem1(id: 2, title: " ", score: 9), DesignSystemItem1(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem1SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem1MergeAndCodable() throws {
        let merged = DesignSystemItem1Rules.merge([DesignSystemItem1(id: 1, title: "old")], [DesignSystemItem1(id: 1, title: "new"), DesignSystemItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem1Format.decode(DesignSystemItem1Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem1Format.score(2.0), "2")
    }

    func testDesignSystemItem1Cache() async {
        let cache = DesignSystemItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem2Normalize() {
        let items = [DesignSystemItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem2(id: 2, title: " ", score: 9), DesignSystemItem2(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem2SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem2MergeAndCodable() throws {
        let merged = DesignSystemItem2Rules.merge([DesignSystemItem2(id: 1, title: "old")], [DesignSystemItem2(id: 1, title: "new"), DesignSystemItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem2Format.decode(DesignSystemItem2Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem2Format.score(2.0), "2")
    }

    func testDesignSystemItem2Cache() async {
        let cache = DesignSystemItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem3Normalize() {
        let items = [DesignSystemItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem3(id: 2, title: " ", score: 9), DesignSystemItem3(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem3SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem3MergeAndCodable() throws {
        let merged = DesignSystemItem3Rules.merge([DesignSystemItem3(id: 1, title: "old")], [DesignSystemItem3(id: 1, title: "new"), DesignSystemItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem3Format.decode(DesignSystemItem3Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem3Format.score(2.0), "2")
    }

    func testDesignSystemItem3Cache() async {
        let cache = DesignSystemItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem4Normalize() {
        let items = [DesignSystemItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem4(id: 2, title: " ", score: 9), DesignSystemItem4(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem4SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem4MergeAndCodable() throws {
        let merged = DesignSystemItem4Rules.merge([DesignSystemItem4(id: 1, title: "old")], [DesignSystemItem4(id: 1, title: "new"), DesignSystemItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem4Format.decode(DesignSystemItem4Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem4Format.score(2.0), "2")
    }

    func testDesignSystemItem4Cache() async {
        let cache = DesignSystemItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem5Normalize() {
        let items = [DesignSystemItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem5(id: 2, title: " ", score: 9), DesignSystemItem5(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem5SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem5MergeAndCodable() throws {
        let merged = DesignSystemItem5Rules.merge([DesignSystemItem5(id: 1, title: "old")], [DesignSystemItem5(id: 1, title: "new"), DesignSystemItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem5Format.decode(DesignSystemItem5Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem5Format.score(2.0), "2")
    }

    func testDesignSystemItem5Cache() async {
        let cache = DesignSystemItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
