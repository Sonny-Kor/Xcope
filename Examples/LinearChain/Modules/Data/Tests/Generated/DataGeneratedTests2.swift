import XCTest
@testable import Data

final class DataGeneratedTests2: XCTestCase {
    func testDataItem12Normalize() {
        let items = [DataItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem12(id: 2, title: " ", score: 9), DataItem12(id: 3, title: "A", score: 2)]
        let result = DataItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem12SummaryAndPage() {
        let items = (0..<10).map { DataItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem12MergeAndCodable() throws {
        let merged = DataItem12Rules.merge([DataItem12(id: 1, title: "old")], [DataItem12(id: 1, title: "new"), DataItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem12Format.decode(DataItem12Format.encode(merged)), merged)
        XCTAssertEqual(DataItem12Format.score(2.0), "2")
    }

    func testDataItem12Cache() async {
        let cache = DataItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem13Normalize() {
        let items = [DataItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem13(id: 2, title: " ", score: 9), DataItem13(id: 3, title: "A", score: 2)]
        let result = DataItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem13SummaryAndPage() {
        let items = (0..<10).map { DataItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem13MergeAndCodable() throws {
        let merged = DataItem13Rules.merge([DataItem13(id: 1, title: "old")], [DataItem13(id: 1, title: "new"), DataItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem13Format.decode(DataItem13Format.encode(merged)), merged)
        XCTAssertEqual(DataItem13Format.score(2.0), "2")
    }

    func testDataItem13Cache() async {
        let cache = DataItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem14Normalize() {
        let items = [DataItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem14(id: 2, title: " ", score: 9), DataItem14(id: 3, title: "A", score: 2)]
        let result = DataItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem14SummaryAndPage() {
        let items = (0..<10).map { DataItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem14MergeAndCodable() throws {
        let merged = DataItem14Rules.merge([DataItem14(id: 1, title: "old")], [DataItem14(id: 1, title: "new"), DataItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem14Format.decode(DataItem14Format.encode(merged)), merged)
        XCTAssertEqual(DataItem14Format.score(2.0), "2")
    }

    func testDataItem14Cache() async {
        let cache = DataItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem15Normalize() {
        let items = [DataItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem15(id: 2, title: " ", score: 9), DataItem15(id: 3, title: "A", score: 2)]
        let result = DataItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem15SummaryAndPage() {
        let items = (0..<10).map { DataItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem15MergeAndCodable() throws {
        let merged = DataItem15Rules.merge([DataItem15(id: 1, title: "old")], [DataItem15(id: 1, title: "new"), DataItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem15Format.decode(DataItem15Format.encode(merged)), merged)
        XCTAssertEqual(DataItem15Format.score(2.0), "2")
    }

    func testDataItem15Cache() async {
        let cache = DataItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem16Normalize() {
        let items = [DataItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem16(id: 2, title: " ", score: 9), DataItem16(id: 3, title: "A", score: 2)]
        let result = DataItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem16SummaryAndPage() {
        let items = (0..<10).map { DataItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem16MergeAndCodable() throws {
        let merged = DataItem16Rules.merge([DataItem16(id: 1, title: "old")], [DataItem16(id: 1, title: "new"), DataItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem16Format.decode(DataItem16Format.encode(merged)), merged)
        XCTAssertEqual(DataItem16Format.score(2.0), "2")
    }

    func testDataItem16Cache() async {
        let cache = DataItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem17Normalize() {
        let items = [DataItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem17(id: 2, title: " ", score: 9), DataItem17(id: 3, title: "A", score: 2)]
        let result = DataItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem17SummaryAndPage() {
        let items = (0..<10).map { DataItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem17MergeAndCodable() throws {
        let merged = DataItem17Rules.merge([DataItem17(id: 1, title: "old")], [DataItem17(id: 1, title: "new"), DataItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem17Format.decode(DataItem17Format.encode(merged)), merged)
        XCTAssertEqual(DataItem17Format.score(2.0), "2")
    }

    func testDataItem17Cache() async {
        let cache = DataItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
