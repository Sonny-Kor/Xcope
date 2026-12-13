import XCTest
@testable import Data

final class DataGeneratedTests0: XCTestCase {
    func testDataItem0Normalize() {
        let items = [DataItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem0(id: 2, title: " ", score: 9), DataItem0(id: 3, title: "A", score: 2)]
        let result = DataItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem0SummaryAndPage() {
        let items = (0..<10).map { DataItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem0MergeAndCodable() throws {
        let merged = DataItem0Rules.merge([DataItem0(id: 1, title: "old")], [DataItem0(id: 1, title: "new"), DataItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem0Format.decode(DataItem0Format.encode(merged)), merged)
        XCTAssertEqual(DataItem0Format.score(2.0), "2")
    }

    func testDataItem0Cache() async {
        let cache = DataItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem1Normalize() {
        let items = [DataItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem1(id: 2, title: " ", score: 9), DataItem1(id: 3, title: "A", score: 2)]
        let result = DataItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem1SummaryAndPage() {
        let items = (0..<10).map { DataItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem1MergeAndCodable() throws {
        let merged = DataItem1Rules.merge([DataItem1(id: 1, title: "old")], [DataItem1(id: 1, title: "new"), DataItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem1Format.decode(DataItem1Format.encode(merged)), merged)
        XCTAssertEqual(DataItem1Format.score(2.0), "2")
    }

    func testDataItem1Cache() async {
        let cache = DataItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem2Normalize() {
        let items = [DataItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem2(id: 2, title: " ", score: 9), DataItem2(id: 3, title: "A", score: 2)]
        let result = DataItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem2SummaryAndPage() {
        let items = (0..<10).map { DataItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem2MergeAndCodable() throws {
        let merged = DataItem2Rules.merge([DataItem2(id: 1, title: "old")], [DataItem2(id: 1, title: "new"), DataItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem2Format.decode(DataItem2Format.encode(merged)), merged)
        XCTAssertEqual(DataItem2Format.score(2.0), "2")
    }

    func testDataItem2Cache() async {
        let cache = DataItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem3Normalize() {
        let items = [DataItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem3(id: 2, title: " ", score: 9), DataItem3(id: 3, title: "A", score: 2)]
        let result = DataItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem3SummaryAndPage() {
        let items = (0..<10).map { DataItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem3MergeAndCodable() throws {
        let merged = DataItem3Rules.merge([DataItem3(id: 1, title: "old")], [DataItem3(id: 1, title: "new"), DataItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem3Format.decode(DataItem3Format.encode(merged)), merged)
        XCTAssertEqual(DataItem3Format.score(2.0), "2")
    }

    func testDataItem3Cache() async {
        let cache = DataItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem4Normalize() {
        let items = [DataItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem4(id: 2, title: " ", score: 9), DataItem4(id: 3, title: "A", score: 2)]
        let result = DataItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem4SummaryAndPage() {
        let items = (0..<10).map { DataItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem4MergeAndCodable() throws {
        let merged = DataItem4Rules.merge([DataItem4(id: 1, title: "old")], [DataItem4(id: 1, title: "new"), DataItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem4Format.decode(DataItem4Format.encode(merged)), merged)
        XCTAssertEqual(DataItem4Format.score(2.0), "2")
    }

    func testDataItem4Cache() async {
        let cache = DataItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem5Normalize() {
        let items = [DataItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem5(id: 2, title: " ", score: 9), DataItem5(id: 3, title: "A", score: 2)]
        let result = DataItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem5SummaryAndPage() {
        let items = (0..<10).map { DataItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem5MergeAndCodable() throws {
        let merged = DataItem5Rules.merge([DataItem5(id: 1, title: "old")], [DataItem5(id: 1, title: "new"), DataItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem5Format.decode(DataItem5Format.encode(merged)), merged)
        XCTAssertEqual(DataItem5Format.score(2.0), "2")
    }

    func testDataItem5Cache() async {
        let cache = DataItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
