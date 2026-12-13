import XCTest
@testable import FeatureSettings

final class FeatureSettingsGeneratedTests1: XCTestCase {
    func testFeatureSettingsItem6Normalize() {
        let items = [FeatureSettingsItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem6(id: 2, title: " ", score: 9), FeatureSettingsItem6(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem6SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem6MergeAndCodable() throws {
        let merged = FeatureSettingsItem6Rules.merge([FeatureSettingsItem6(id: 1, title: "old")], [FeatureSettingsItem6(id: 1, title: "new"), FeatureSettingsItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem6Format.decode(FeatureSettingsItem6Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem6Format.score(2.0), "2")
    }

    func testFeatureSettingsItem6Cache() async {
        let cache = FeatureSettingsItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem7Normalize() {
        let items = [FeatureSettingsItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem7(id: 2, title: " ", score: 9), FeatureSettingsItem7(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem7SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem7MergeAndCodable() throws {
        let merged = FeatureSettingsItem7Rules.merge([FeatureSettingsItem7(id: 1, title: "old")], [FeatureSettingsItem7(id: 1, title: "new"), FeatureSettingsItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem7Format.decode(FeatureSettingsItem7Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem7Format.score(2.0), "2")
    }

    func testFeatureSettingsItem7Cache() async {
        let cache = FeatureSettingsItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem8Normalize() {
        let items = [FeatureSettingsItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem8(id: 2, title: " ", score: 9), FeatureSettingsItem8(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem8SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem8MergeAndCodable() throws {
        let merged = FeatureSettingsItem8Rules.merge([FeatureSettingsItem8(id: 1, title: "old")], [FeatureSettingsItem8(id: 1, title: "new"), FeatureSettingsItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem8Format.decode(FeatureSettingsItem8Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem8Format.score(2.0), "2")
    }

    func testFeatureSettingsItem8Cache() async {
        let cache = FeatureSettingsItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem9Normalize() {
        let items = [FeatureSettingsItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem9(id: 2, title: " ", score: 9), FeatureSettingsItem9(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem9SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem9MergeAndCodable() throws {
        let merged = FeatureSettingsItem9Rules.merge([FeatureSettingsItem9(id: 1, title: "old")], [FeatureSettingsItem9(id: 1, title: "new"), FeatureSettingsItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem9Format.decode(FeatureSettingsItem9Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem9Format.score(2.0), "2")
    }

    func testFeatureSettingsItem9Cache() async {
        let cache = FeatureSettingsItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem10Normalize() {
        let items = [FeatureSettingsItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem10(id: 2, title: " ", score: 9), FeatureSettingsItem10(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem10SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem10MergeAndCodable() throws {
        let merged = FeatureSettingsItem10Rules.merge([FeatureSettingsItem10(id: 1, title: "old")], [FeatureSettingsItem10(id: 1, title: "new"), FeatureSettingsItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem10Format.decode(FeatureSettingsItem10Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem10Format.score(2.0), "2")
    }

    func testFeatureSettingsItem10Cache() async {
        let cache = FeatureSettingsItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem11Normalize() {
        let items = [FeatureSettingsItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem11(id: 2, title: " ", score: 9), FeatureSettingsItem11(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem11SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem11MergeAndCodable() throws {
        let merged = FeatureSettingsItem11Rules.merge([FeatureSettingsItem11(id: 1, title: "old")], [FeatureSettingsItem11(id: 1, title: "new"), FeatureSettingsItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem11Format.decode(FeatureSettingsItem11Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem11Format.score(2.0), "2")
    }

    func testFeatureSettingsItem11Cache() async {
        let cache = FeatureSettingsItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
