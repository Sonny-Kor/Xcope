import XCTest
@testable import Data

final class DataGeneratedTests1: XCTestCase {
    func testDataItem6Normalize() {
        let items = [DataItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem6(id: 2, title: " ", score: 9), DataItem6(id: 3, title: "A", score: 2)]
        let result = DataItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem6SummaryAndPage() {
        let items = (0..<10).map { DataItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem6MergeAndCodable() throws {
        let merged = DataItem6Rules.merge([DataItem6(id: 1, title: "old")], [DataItem6(id: 1, title: "new"), DataItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem6Format.decode(DataItem6Format.encode(merged)), merged)
        XCTAssertEqual(DataItem6Format.score(2.0), "2")
    }

    func testDataItem6Cache() async {
        let cache = DataItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem7Normalize() {
        let items = [DataItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem7(id: 2, title: " ", score: 9), DataItem7(id: 3, title: "A", score: 2)]
        let result = DataItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem7SummaryAndPage() {
        let items = (0..<10).map { DataItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem7MergeAndCodable() throws {
        let merged = DataItem7Rules.merge([DataItem7(id: 1, title: "old")], [DataItem7(id: 1, title: "new"), DataItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem7Format.decode(DataItem7Format.encode(merged)), merged)
        XCTAssertEqual(DataItem7Format.score(2.0), "2")
    }

    func testDataItem7Cache() async {
        let cache = DataItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem8Normalize() {
        let items = [DataItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem8(id: 2, title: " ", score: 9), DataItem8(id: 3, title: "A", score: 2)]
        let result = DataItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem8SummaryAndPage() {
        let items = (0..<10).map { DataItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem8MergeAndCodable() throws {
        let merged = DataItem8Rules.merge([DataItem8(id: 1, title: "old")], [DataItem8(id: 1, title: "new"), DataItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem8Format.decode(DataItem8Format.encode(merged)), merged)
        XCTAssertEqual(DataItem8Format.score(2.0), "2")
    }

    func testDataItem8Cache() async {
        let cache = DataItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem9Normalize() {
        let items = [DataItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem9(id: 2, title: " ", score: 9), DataItem9(id: 3, title: "A", score: 2)]
        let result = DataItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem9SummaryAndPage() {
        let items = (0..<10).map { DataItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem9MergeAndCodable() throws {
        let merged = DataItem9Rules.merge([DataItem9(id: 1, title: "old")], [DataItem9(id: 1, title: "new"), DataItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem9Format.decode(DataItem9Format.encode(merged)), merged)
        XCTAssertEqual(DataItem9Format.score(2.0), "2")
    }

    func testDataItem9Cache() async {
        let cache = DataItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem10Normalize() {
        let items = [DataItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem10(id: 2, title: " ", score: 9), DataItem10(id: 3, title: "A", score: 2)]
        let result = DataItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem10SummaryAndPage() {
        let items = (0..<10).map { DataItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem10MergeAndCodable() throws {
        let merged = DataItem10Rules.merge([DataItem10(id: 1, title: "old")], [DataItem10(id: 1, title: "new"), DataItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem10Format.decode(DataItem10Format.encode(merged)), merged)
        XCTAssertEqual(DataItem10Format.score(2.0), "2")
    }

    func testDataItem10Cache() async {
        let cache = DataItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDataItem11Normalize() {
        let items = [DataItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DataItem11(id: 2, title: " ", score: 9), DataItem11(id: 3, title: "A", score: 2)]
        let result = DataItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDataItem11SummaryAndPage() {
        let items = (0..<10).map { DataItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DataItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(DataItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DataItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDataItem11MergeAndCodable() throws {
        let merged = DataItem11Rules.merge([DataItem11(id: 1, title: "old")], [DataItem11(id: 1, title: "new"), DataItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DataItem11Format.decode(DataItem11Format.encode(merged)), merged)
        XCTAssertEqual(DataItem11Format.score(2.0), "2")
    }

    func testDataItem11Cache() async {
        let cache = DataItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(DataItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
