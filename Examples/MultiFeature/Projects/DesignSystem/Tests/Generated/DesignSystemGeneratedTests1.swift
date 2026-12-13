import XCTest
@testable import DesignSystem

final class DesignSystemGeneratedTests1: XCTestCase {
    func testDesignSystemItem6Normalize() {
        let items = [DesignSystemItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem6(id: 2, title: " ", score: 9), DesignSystemItem6(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem6SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem6MergeAndCodable() throws {
        let merged = DesignSystemItem6Rules.merge([DesignSystemItem6(id: 1, title: "old")], [DesignSystemItem6(id: 1, title: "new"), DesignSystemItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem6Format.decode(DesignSystemItem6Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem6Format.score(2.0), "2")
    }

    func testDesignSystemItem6Cache() async {
        let cache = DesignSystemItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem7Normalize() {
        let items = [DesignSystemItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem7(id: 2, title: " ", score: 9), DesignSystemItem7(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem7SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem7MergeAndCodable() throws {
        let merged = DesignSystemItem7Rules.merge([DesignSystemItem7(id: 1, title: "old")], [DesignSystemItem7(id: 1, title: "new"), DesignSystemItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem7Format.decode(DesignSystemItem7Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem7Format.score(2.0), "2")
    }

    func testDesignSystemItem7Cache() async {
        let cache = DesignSystemItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem8Normalize() {
        let items = [DesignSystemItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem8(id: 2, title: " ", score: 9), DesignSystemItem8(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem8SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem8MergeAndCodable() throws {
        let merged = DesignSystemItem8Rules.merge([DesignSystemItem8(id: 1, title: "old")], [DesignSystemItem8(id: 1, title: "new"), DesignSystemItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem8Format.decode(DesignSystemItem8Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem8Format.score(2.0), "2")
    }

    func testDesignSystemItem8Cache() async {
        let cache = DesignSystemItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem9Normalize() {
        let items = [DesignSystemItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem9(id: 2, title: " ", score: 9), DesignSystemItem9(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem9SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem9MergeAndCodable() throws {
        let merged = DesignSystemItem9Rules.merge([DesignSystemItem9(id: 1, title: "old")], [DesignSystemItem9(id: 1, title: "new"), DesignSystemItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem9Format.decode(DesignSystemItem9Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem9Format.score(2.0), "2")
    }

    func testDesignSystemItem9Cache() async {
        let cache = DesignSystemItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem10Normalize() {
        let items = [DesignSystemItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem10(id: 2, title: " ", score: 9), DesignSystemItem10(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem10SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem10MergeAndCodable() throws {
        let merged = DesignSystemItem10Rules.merge([DesignSystemItem10(id: 1, title: "old")], [DesignSystemItem10(id: 1, title: "new"), DesignSystemItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem10Format.decode(DesignSystemItem10Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem10Format.score(2.0), "2")
    }

    func testDesignSystemItem10Cache() async {
        let cache = DesignSystemItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem11Normalize() {
        let items = [DesignSystemItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem11(id: 2, title: " ", score: 9), DesignSystemItem11(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem11SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem11MergeAndCodable() throws {
        let merged = DesignSystemItem11Rules.merge([DesignSystemItem11(id: 1, title: "old")], [DesignSystemItem11(id: 1, title: "new"), DesignSystemItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem11Format.decode(DesignSystemItem11Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem11Format.score(2.0), "2")
    }

    func testDesignSystemItem11Cache() async {
        let cache = DesignSystemItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
