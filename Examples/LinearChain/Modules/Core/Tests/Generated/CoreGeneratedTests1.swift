import XCTest
@testable import Core

final class CoreGeneratedTests1: XCTestCase {
    func testCoreItem6Normalize() {
        let items = [CoreItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem6(id: 2, title: " ", score: 9), CoreItem6(id: 3, title: "A", score: 2)]
        let result = CoreItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem6SummaryAndPage() {
        let items = (0..<10).map { CoreItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem6MergeAndCodable() throws {
        let merged = CoreItem6Rules.merge([CoreItem6(id: 1, title: "old")], [CoreItem6(id: 1, title: "new"), CoreItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem6Format.decode(CoreItem6Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem6Format.score(2.0), "2")
    }

    func testCoreItem6Cache() async {
        let cache = CoreItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem7Normalize() {
        let items = [CoreItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem7(id: 2, title: " ", score: 9), CoreItem7(id: 3, title: "A", score: 2)]
        let result = CoreItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem7SummaryAndPage() {
        let items = (0..<10).map { CoreItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem7MergeAndCodable() throws {
        let merged = CoreItem7Rules.merge([CoreItem7(id: 1, title: "old")], [CoreItem7(id: 1, title: "new"), CoreItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem7Format.decode(CoreItem7Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem7Format.score(2.0), "2")
    }

    func testCoreItem7Cache() async {
        let cache = CoreItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem8Normalize() {
        let items = [CoreItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem8(id: 2, title: " ", score: 9), CoreItem8(id: 3, title: "A", score: 2)]
        let result = CoreItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem8SummaryAndPage() {
        let items = (0..<10).map { CoreItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem8MergeAndCodable() throws {
        let merged = CoreItem8Rules.merge([CoreItem8(id: 1, title: "old")], [CoreItem8(id: 1, title: "new"), CoreItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem8Format.decode(CoreItem8Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem8Format.score(2.0), "2")
    }

    func testCoreItem8Cache() async {
        let cache = CoreItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem9Normalize() {
        let items = [CoreItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem9(id: 2, title: " ", score: 9), CoreItem9(id: 3, title: "A", score: 2)]
        let result = CoreItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem9SummaryAndPage() {
        let items = (0..<10).map { CoreItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem9MergeAndCodable() throws {
        let merged = CoreItem9Rules.merge([CoreItem9(id: 1, title: "old")], [CoreItem9(id: 1, title: "new"), CoreItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem9Format.decode(CoreItem9Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem9Format.score(2.0), "2")
    }

    func testCoreItem9Cache() async {
        let cache = CoreItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem10Normalize() {
        let items = [CoreItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem10(id: 2, title: " ", score: 9), CoreItem10(id: 3, title: "A", score: 2)]
        let result = CoreItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem10SummaryAndPage() {
        let items = (0..<10).map { CoreItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem10MergeAndCodable() throws {
        let merged = CoreItem10Rules.merge([CoreItem10(id: 1, title: "old")], [CoreItem10(id: 1, title: "new"), CoreItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem10Format.decode(CoreItem10Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem10Format.score(2.0), "2")
    }

    func testCoreItem10Cache() async {
        let cache = CoreItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem11Normalize() {
        let items = [CoreItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem11(id: 2, title: " ", score: 9), CoreItem11(id: 3, title: "A", score: 2)]
        let result = CoreItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem11SummaryAndPage() {
        let items = (0..<10).map { CoreItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem11MergeAndCodable() throws {
        let merged = CoreItem11Rules.merge([CoreItem11(id: 1, title: "old")], [CoreItem11(id: 1, title: "new"), CoreItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem11Format.decode(CoreItem11Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem11Format.score(2.0), "2")
    }

    func testCoreItem11Cache() async {
        let cache = CoreItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
