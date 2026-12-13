import XCTest
@testable import Domain

final class DomainGeneratedTests1: XCTestCase {
    func testDomainItem6Normalize() {
        let items = [DomainItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem6(id: 2, title: " ", score: 9), DomainItem6(id: 3, title: "A", score: 2)]
        let result = DomainItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem6SummaryAndPage() {
        let items = (0..<10).map { DomainItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem6MergeAndCodable() throws {
        let merged = DomainItem6Rules.merge([DomainItem6(id: 1, title: "old")], [DomainItem6(id: 1, title: "new"), DomainItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem6Format.decode(DomainItem6Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem6Format.score(2.0), "2")
    }

    func testDomainItem6Cache() async {
        let cache = DomainItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem7Normalize() {
        let items = [DomainItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem7(id: 2, title: " ", score: 9), DomainItem7(id: 3, title: "A", score: 2)]
        let result = DomainItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem7SummaryAndPage() {
        let items = (0..<10).map { DomainItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem7MergeAndCodable() throws {
        let merged = DomainItem7Rules.merge([DomainItem7(id: 1, title: "old")], [DomainItem7(id: 1, title: "new"), DomainItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem7Format.decode(DomainItem7Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem7Format.score(2.0), "2")
    }

    func testDomainItem7Cache() async {
        let cache = DomainItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem8Normalize() {
        let items = [DomainItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem8(id: 2, title: " ", score: 9), DomainItem8(id: 3, title: "A", score: 2)]
        let result = DomainItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem8SummaryAndPage() {
        let items = (0..<10).map { DomainItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem8MergeAndCodable() throws {
        let merged = DomainItem8Rules.merge([DomainItem8(id: 1, title: "old")], [DomainItem8(id: 1, title: "new"), DomainItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem8Format.decode(DomainItem8Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem8Format.score(2.0), "2")
    }

    func testDomainItem8Cache() async {
        let cache = DomainItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem9Normalize() {
        let items = [DomainItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem9(id: 2, title: " ", score: 9), DomainItem9(id: 3, title: "A", score: 2)]
        let result = DomainItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem9SummaryAndPage() {
        let items = (0..<10).map { DomainItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem9MergeAndCodable() throws {
        let merged = DomainItem9Rules.merge([DomainItem9(id: 1, title: "old")], [DomainItem9(id: 1, title: "new"), DomainItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem9Format.decode(DomainItem9Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem9Format.score(2.0), "2")
    }

    func testDomainItem9Cache() async {
        let cache = DomainItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem10Normalize() {
        let items = [DomainItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem10(id: 2, title: " ", score: 9), DomainItem10(id: 3, title: "A", score: 2)]
        let result = DomainItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem10SummaryAndPage() {
        let items = (0..<10).map { DomainItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem10MergeAndCodable() throws {
        let merged = DomainItem10Rules.merge([DomainItem10(id: 1, title: "old")], [DomainItem10(id: 1, title: "new"), DomainItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem10Format.decode(DomainItem10Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem10Format.score(2.0), "2")
    }

    func testDomainItem10Cache() async {
        let cache = DomainItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem11Normalize() {
        let items = [DomainItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem11(id: 2, title: " ", score: 9), DomainItem11(id: 3, title: "A", score: 2)]
        let result = DomainItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem11SummaryAndPage() {
        let items = (0..<10).map { DomainItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem11MergeAndCodable() throws {
        let merged = DomainItem11Rules.merge([DomainItem11(id: 1, title: "old")], [DomainItem11(id: 1, title: "new"), DomainItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem11Format.decode(DomainItem11Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem11Format.score(2.0), "2")
    }

    func testDomainItem11Cache() async {
        let cache = DomainItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
