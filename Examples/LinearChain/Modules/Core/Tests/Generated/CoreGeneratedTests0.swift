import XCTest
@testable import Core

final class CoreGeneratedTests0: XCTestCase {
    func testCoreItem0Normalize() {
        let items = [CoreItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem0(id: 2, title: " ", score: 9), CoreItem0(id: 3, title: "A", score: 2)]
        let result = CoreItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem0SummaryAndPage() {
        let items = (0..<10).map { CoreItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem0MergeAndCodable() throws {
        let merged = CoreItem0Rules.merge([CoreItem0(id: 1, title: "old")], [CoreItem0(id: 1, title: "new"), CoreItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem0Format.decode(CoreItem0Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem0Format.score(2.0), "2")
    }

    func testCoreItem0Cache() async {
        let cache = CoreItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem1Normalize() {
        let items = [CoreItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem1(id: 2, title: " ", score: 9), CoreItem1(id: 3, title: "A", score: 2)]
        let result = CoreItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem1SummaryAndPage() {
        let items = (0..<10).map { CoreItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem1MergeAndCodable() throws {
        let merged = CoreItem1Rules.merge([CoreItem1(id: 1, title: "old")], [CoreItem1(id: 1, title: "new"), CoreItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem1Format.decode(CoreItem1Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem1Format.score(2.0), "2")
    }

    func testCoreItem1Cache() async {
        let cache = CoreItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem2Normalize() {
        let items = [CoreItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem2(id: 2, title: " ", score: 9), CoreItem2(id: 3, title: "A", score: 2)]
        let result = CoreItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem2SummaryAndPage() {
        let items = (0..<10).map { CoreItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem2MergeAndCodable() throws {
        let merged = CoreItem2Rules.merge([CoreItem2(id: 1, title: "old")], [CoreItem2(id: 1, title: "new"), CoreItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem2Format.decode(CoreItem2Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem2Format.score(2.0), "2")
    }

    func testCoreItem2Cache() async {
        let cache = CoreItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem3Normalize() {
        let items = [CoreItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem3(id: 2, title: " ", score: 9), CoreItem3(id: 3, title: "A", score: 2)]
        let result = CoreItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem3SummaryAndPage() {
        let items = (0..<10).map { CoreItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem3MergeAndCodable() throws {
        let merged = CoreItem3Rules.merge([CoreItem3(id: 1, title: "old")], [CoreItem3(id: 1, title: "new"), CoreItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem3Format.decode(CoreItem3Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem3Format.score(2.0), "2")
    }

    func testCoreItem3Cache() async {
        let cache = CoreItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem4Normalize() {
        let items = [CoreItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem4(id: 2, title: " ", score: 9), CoreItem4(id: 3, title: "A", score: 2)]
        let result = CoreItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem4SummaryAndPage() {
        let items = (0..<10).map { CoreItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem4MergeAndCodable() throws {
        let merged = CoreItem4Rules.merge([CoreItem4(id: 1, title: "old")], [CoreItem4(id: 1, title: "new"), CoreItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem4Format.decode(CoreItem4Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem4Format.score(2.0), "2")
    }

    func testCoreItem4Cache() async {
        let cache = CoreItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem5Normalize() {
        let items = [CoreItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem5(id: 2, title: " ", score: 9), CoreItem5(id: 3, title: "A", score: 2)]
        let result = CoreItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem5SummaryAndPage() {
        let items = (0..<10).map { CoreItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem5MergeAndCodable() throws {
        let merged = CoreItem5Rules.merge([CoreItem5(id: 1, title: "old")], [CoreItem5(id: 1, title: "new"), CoreItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem5Format.decode(CoreItem5Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem5Format.score(2.0), "2")
    }

    func testCoreItem5Cache() async {
        let cache = CoreItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
