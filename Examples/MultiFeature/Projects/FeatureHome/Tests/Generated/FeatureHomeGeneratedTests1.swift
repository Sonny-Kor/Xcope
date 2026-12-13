import XCTest
@testable import FeatureHome

final class FeatureHomeGeneratedTests1: XCTestCase {
    func testFeatureHomeItem6Normalize() {
        let items = [FeatureHomeItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem6(id: 2, title: " ", score: 9), FeatureHomeItem6(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem6SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem6MergeAndCodable() throws {
        let merged = FeatureHomeItem6Rules.merge([FeatureHomeItem6(id: 1, title: "old")], [FeatureHomeItem6(id: 1, title: "new"), FeatureHomeItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem6Format.decode(FeatureHomeItem6Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem6Format.score(2.0), "2")
    }

    func testFeatureHomeItem6Cache() async {
        let cache = FeatureHomeItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem7Normalize() {
        let items = [FeatureHomeItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem7(id: 2, title: " ", score: 9), FeatureHomeItem7(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem7SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem7MergeAndCodable() throws {
        let merged = FeatureHomeItem7Rules.merge([FeatureHomeItem7(id: 1, title: "old")], [FeatureHomeItem7(id: 1, title: "new"), FeatureHomeItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem7Format.decode(FeatureHomeItem7Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem7Format.score(2.0), "2")
    }

    func testFeatureHomeItem7Cache() async {
        let cache = FeatureHomeItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem8Normalize() {
        let items = [FeatureHomeItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem8(id: 2, title: " ", score: 9), FeatureHomeItem8(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem8SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem8MergeAndCodable() throws {
        let merged = FeatureHomeItem8Rules.merge([FeatureHomeItem8(id: 1, title: "old")], [FeatureHomeItem8(id: 1, title: "new"), FeatureHomeItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem8Format.decode(FeatureHomeItem8Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem8Format.score(2.0), "2")
    }

    func testFeatureHomeItem8Cache() async {
        let cache = FeatureHomeItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem9Normalize() {
        let items = [FeatureHomeItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem9(id: 2, title: " ", score: 9), FeatureHomeItem9(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem9SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem9MergeAndCodable() throws {
        let merged = FeatureHomeItem9Rules.merge([FeatureHomeItem9(id: 1, title: "old")], [FeatureHomeItem9(id: 1, title: "new"), FeatureHomeItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem9Format.decode(FeatureHomeItem9Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem9Format.score(2.0), "2")
    }

    func testFeatureHomeItem9Cache() async {
        let cache = FeatureHomeItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem10Normalize() {
        let items = [FeatureHomeItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem10(id: 2, title: " ", score: 9), FeatureHomeItem10(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem10SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem10MergeAndCodable() throws {
        let merged = FeatureHomeItem10Rules.merge([FeatureHomeItem10(id: 1, title: "old")], [FeatureHomeItem10(id: 1, title: "new"), FeatureHomeItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem10Format.decode(FeatureHomeItem10Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem10Format.score(2.0), "2")
    }

    func testFeatureHomeItem10Cache() async {
        let cache = FeatureHomeItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem11Normalize() {
        let items = [FeatureHomeItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem11(id: 2, title: " ", score: 9), FeatureHomeItem11(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem11SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem11MergeAndCodable() throws {
        let merged = FeatureHomeItem11Rules.merge([FeatureHomeItem11(id: 1, title: "old")], [FeatureHomeItem11(id: 1, title: "new"), FeatureHomeItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem11Format.decode(FeatureHomeItem11Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem11Format.score(2.0), "2")
    }

    func testFeatureHomeItem11Cache() async {
        let cache = FeatureHomeItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
