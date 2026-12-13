import XCTest
@testable import FeatureProfile

final class FeatureProfileGeneratedTests1: XCTestCase {
    func testFeatureProfileItem6Normalize() {
        let items = [FeatureProfileItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem6(id: 2, title: " ", score: 9), FeatureProfileItem6(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem6SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem6MergeAndCodable() throws {
        let merged = FeatureProfileItem6Rules.merge([FeatureProfileItem6(id: 1, title: "old")], [FeatureProfileItem6(id: 1, title: "new"), FeatureProfileItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem6Format.decode(FeatureProfileItem6Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem6Format.score(2.0), "2")
    }

    func testFeatureProfileItem6Cache() async {
        let cache = FeatureProfileItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem7Normalize() {
        let items = [FeatureProfileItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem7(id: 2, title: " ", score: 9), FeatureProfileItem7(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem7SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem7MergeAndCodable() throws {
        let merged = FeatureProfileItem7Rules.merge([FeatureProfileItem7(id: 1, title: "old")], [FeatureProfileItem7(id: 1, title: "new"), FeatureProfileItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem7Format.decode(FeatureProfileItem7Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem7Format.score(2.0), "2")
    }

    func testFeatureProfileItem7Cache() async {
        let cache = FeatureProfileItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem8Normalize() {
        let items = [FeatureProfileItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem8(id: 2, title: " ", score: 9), FeatureProfileItem8(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem8SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem8MergeAndCodable() throws {
        let merged = FeatureProfileItem8Rules.merge([FeatureProfileItem8(id: 1, title: "old")], [FeatureProfileItem8(id: 1, title: "new"), FeatureProfileItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem8Format.decode(FeatureProfileItem8Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem8Format.score(2.0), "2")
    }

    func testFeatureProfileItem8Cache() async {
        let cache = FeatureProfileItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem9Normalize() {
        let items = [FeatureProfileItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem9(id: 2, title: " ", score: 9), FeatureProfileItem9(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem9SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem9MergeAndCodable() throws {
        let merged = FeatureProfileItem9Rules.merge([FeatureProfileItem9(id: 1, title: "old")], [FeatureProfileItem9(id: 1, title: "new"), FeatureProfileItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem9Format.decode(FeatureProfileItem9Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem9Format.score(2.0), "2")
    }

    func testFeatureProfileItem9Cache() async {
        let cache = FeatureProfileItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem10Normalize() {
        let items = [FeatureProfileItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem10(id: 2, title: " ", score: 9), FeatureProfileItem10(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem10SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem10MergeAndCodable() throws {
        let merged = FeatureProfileItem10Rules.merge([FeatureProfileItem10(id: 1, title: "old")], [FeatureProfileItem10(id: 1, title: "new"), FeatureProfileItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem10Format.decode(FeatureProfileItem10Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem10Format.score(2.0), "2")
    }

    func testFeatureProfileItem10Cache() async {
        let cache = FeatureProfileItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem11Normalize() {
        let items = [FeatureProfileItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem11(id: 2, title: " ", score: 9), FeatureProfileItem11(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem11SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem11MergeAndCodable() throws {
        let merged = FeatureProfileItem11Rules.merge([FeatureProfileItem11(id: 1, title: "old")], [FeatureProfileItem11(id: 1, title: "new"), FeatureProfileItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem11Format.decode(FeatureProfileItem11Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem11Format.score(2.0), "2")
    }

    func testFeatureProfileItem11Cache() async {
        let cache = FeatureProfileItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
