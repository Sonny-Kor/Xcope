import XCTest
@testable import Data

final class DataGeneratedTests3: XCTestCase {
    func testDataItem18Normalize() {
        let items = [DataItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem18(id: 2, title: " ", score: 9), DataItem18(id: 3, title: "A", score: 2)]
        let result = DataItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem18SummaryAndPage() {
        let items = (0..<10).map { DataItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem18MergeAndCodable() throws {
        let merged = DataItem18Rules.merge([DataItem18(id: 1, title: "old")], [DataItem18(id: 1, title: "new"), DataItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem18Format.decode(DataItem18Format.encode(merged)), merged)
        XCTAssertEqual(DataItem18Format.score(2.0), "2")
    }

    func testDataItem18Cache() async {
        let cache = DataItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem19Normalize() {
        let items = [DataItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem19(id: 2, title: " ", score: 9), DataItem19(id: 3, title: "A", score: 2)]
        let result = DataItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem19SummaryAndPage() {
        let items = (0..<10).map { DataItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem19MergeAndCodable() throws {
        let merged = DataItem19Rules.merge([DataItem19(id: 1, title: "old")], [DataItem19(id: 1, title: "new"), DataItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem19Format.decode(DataItem19Format.encode(merged)), merged)
        XCTAssertEqual(DataItem19Format.score(2.0), "2")
    }

    func testDataItem19Cache() async {
        let cache = DataItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem20Normalize() {
        let items = [DataItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem20(id: 2, title: " ", score: 9), DataItem20(id: 3, title: "A", score: 2)]
        let result = DataItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem20SummaryAndPage() {
        let items = (0..<10).map { DataItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem20MergeAndCodable() throws {
        let merged = DataItem20Rules.merge([DataItem20(id: 1, title: "old")], [DataItem20(id: 1, title: "new"), DataItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem20Format.decode(DataItem20Format.encode(merged)), merged)
        XCTAssertEqual(DataItem20Format.score(2.0), "2")
    }

    func testDataItem20Cache() async {
        let cache = DataItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem21Normalize() {
        let items = [DataItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem21(id: 2, title: " ", score: 9), DataItem21(id: 3, title: "A", score: 2)]
        let result = DataItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem21SummaryAndPage() {
        let items = (0..<10).map { DataItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem21MergeAndCodable() throws {
        let merged = DataItem21Rules.merge([DataItem21(id: 1, title: "old")], [DataItem21(id: 1, title: "new"), DataItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem21Format.decode(DataItem21Format.encode(merged)), merged)
        XCTAssertEqual(DataItem21Format.score(2.0), "2")
    }

    func testDataItem21Cache() async {
        let cache = DataItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem22Normalize() {
        let items = [DataItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem22(id: 2, title: " ", score: 9), DataItem22(id: 3, title: "A", score: 2)]
        let result = DataItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem22SummaryAndPage() {
        let items = (0..<10).map { DataItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem22MergeAndCodable() throws {
        let merged = DataItem22Rules.merge([DataItem22(id: 1, title: "old")], [DataItem22(id: 1, title: "new"), DataItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem22Format.decode(DataItem22Format.encode(merged)), merged)
        XCTAssertEqual(DataItem22Format.score(2.0), "2")
    }

    func testDataItem22Cache() async {
        let cache = DataItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem23Normalize() {
        let items = [DataItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem23(id: 2, title: " ", score: 9), DataItem23(id: 3, title: "A", score: 2)]
        let result = DataItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem23SummaryAndPage() {
        let items = (0..<10).map { DataItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem23MergeAndCodable() throws {
        let merged = DataItem23Rules.merge([DataItem23(id: 1, title: "old")], [DataItem23(id: 1, title: "new"), DataItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem23Format.decode(DataItem23Format.encode(merged)), merged)
        XCTAssertEqual(DataItem23Format.score(2.0), "2")
    }

    func testDataItem23Cache() async {
        let cache = DataItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
