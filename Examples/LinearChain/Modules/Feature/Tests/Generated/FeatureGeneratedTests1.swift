import XCTest
@testable import Feature

final class FeatureGeneratedTests1: XCTestCase {
    func testFeatureItem6Normalize() {
        let items = [FeatureItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem6(id: 2, title: " ", score: 9), FeatureItem6(id: 3, title: "A", score: 2)]
        let result = FeatureItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem6SummaryAndPage() {
        let items = (0..<10).map { FeatureItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem6MergeAndCodable() throws {
        let merged = FeatureItem6Rules.merge([FeatureItem6(id: 1, title: "old")], [FeatureItem6(id: 1, title: "new"), FeatureItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem6Format.decode(FeatureItem6Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem6Format.score(2.0), "2")
    }

    func testFeatureItem6Cache() async {
        let cache = FeatureItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem7Normalize() {
        let items = [FeatureItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem7(id: 2, title: " ", score: 9), FeatureItem7(id: 3, title: "A", score: 2)]
        let result = FeatureItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem7SummaryAndPage() {
        let items = (0..<10).map { FeatureItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem7MergeAndCodable() throws {
        let merged = FeatureItem7Rules.merge([FeatureItem7(id: 1, title: "old")], [FeatureItem7(id: 1, title: "new"), FeatureItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem7Format.decode(FeatureItem7Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem7Format.score(2.0), "2")
    }

    func testFeatureItem7Cache() async {
        let cache = FeatureItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem8Normalize() {
        let items = [FeatureItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem8(id: 2, title: " ", score: 9), FeatureItem8(id: 3, title: "A", score: 2)]
        let result = FeatureItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem8SummaryAndPage() {
        let items = (0..<10).map { FeatureItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem8MergeAndCodable() throws {
        let merged = FeatureItem8Rules.merge([FeatureItem8(id: 1, title: "old")], [FeatureItem8(id: 1, title: "new"), FeatureItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem8Format.decode(FeatureItem8Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem8Format.score(2.0), "2")
    }

    func testFeatureItem8Cache() async {
        let cache = FeatureItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem9Normalize() {
        let items = [FeatureItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem9(id: 2, title: " ", score: 9), FeatureItem9(id: 3, title: "A", score: 2)]
        let result = FeatureItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem9SummaryAndPage() {
        let items = (0..<10).map { FeatureItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem9MergeAndCodable() throws {
        let merged = FeatureItem9Rules.merge([FeatureItem9(id: 1, title: "old")], [FeatureItem9(id: 1, title: "new"), FeatureItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem9Format.decode(FeatureItem9Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem9Format.score(2.0), "2")
    }

    func testFeatureItem9Cache() async {
        let cache = FeatureItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem10Normalize() {
        let items = [FeatureItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem10(id: 2, title: " ", score: 9), FeatureItem10(id: 3, title: "A", score: 2)]
        let result = FeatureItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem10SummaryAndPage() {
        let items = (0..<10).map { FeatureItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem10MergeAndCodable() throws {
        let merged = FeatureItem10Rules.merge([FeatureItem10(id: 1, title: "old")], [FeatureItem10(id: 1, title: "new"), FeatureItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem10Format.decode(FeatureItem10Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem10Format.score(2.0), "2")
    }

    func testFeatureItem10Cache() async {
        let cache = FeatureItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem11Normalize() {
        let items = [FeatureItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem11(id: 2, title: " ", score: 9), FeatureItem11(id: 3, title: "A", score: 2)]
        let result = FeatureItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem11SummaryAndPage() {
        let items = (0..<10).map { FeatureItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem11MergeAndCodable() throws {
        let merged = FeatureItem11Rules.merge([FeatureItem11(id: 1, title: "old")], [FeatureItem11(id: 1, title: "new"), FeatureItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem11Format.decode(FeatureItem11Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem11Format.score(2.0), "2")
    }

    func testFeatureItem11Cache() async {
        let cache = FeatureItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
