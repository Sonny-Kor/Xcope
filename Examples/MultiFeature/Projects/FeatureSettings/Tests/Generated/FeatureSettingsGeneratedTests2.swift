import XCTest
@testable import FeatureSettings

final class FeatureSettingsGeneratedTests2: XCTestCase {
    func testFeatureSettingsItem12Normalize() {
        let items = [FeatureSettingsItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem12(id: 2, title: " ", score: 9), FeatureSettingsItem12(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem12SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem12MergeAndCodable() throws {
        let merged = FeatureSettingsItem12Rules.merge([FeatureSettingsItem12(id: 1, title: "old")], [FeatureSettingsItem12(id: 1, title: "new"), FeatureSettingsItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem12Format.decode(FeatureSettingsItem12Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem12Format.score(2.0), "2")
    }

    func testFeatureSettingsItem12Cache() async {
        let cache = FeatureSettingsItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem13Normalize() {
        let items = [FeatureSettingsItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem13(id: 2, title: " ", score: 9), FeatureSettingsItem13(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem13SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem13MergeAndCodable() throws {
        let merged = FeatureSettingsItem13Rules.merge([FeatureSettingsItem13(id: 1, title: "old")], [FeatureSettingsItem13(id: 1, title: "new"), FeatureSettingsItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem13Format.decode(FeatureSettingsItem13Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem13Format.score(2.0), "2")
    }

    func testFeatureSettingsItem13Cache() async {
        let cache = FeatureSettingsItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem14Normalize() {
        let items = [FeatureSettingsItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem14(id: 2, title: " ", score: 9), FeatureSettingsItem14(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem14SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem14MergeAndCodable() throws {
        let merged = FeatureSettingsItem14Rules.merge([FeatureSettingsItem14(id: 1, title: "old")], [FeatureSettingsItem14(id: 1, title: "new"), FeatureSettingsItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem14Format.decode(FeatureSettingsItem14Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem14Format.score(2.0), "2")
    }

    func testFeatureSettingsItem14Cache() async {
        let cache = FeatureSettingsItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem15Normalize() {
        let items = [FeatureSettingsItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem15(id: 2, title: " ", score: 9), FeatureSettingsItem15(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem15SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem15MergeAndCodable() throws {
        let merged = FeatureSettingsItem15Rules.merge([FeatureSettingsItem15(id: 1, title: "old")], [FeatureSettingsItem15(id: 1, title: "new"), FeatureSettingsItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem15Format.decode(FeatureSettingsItem15Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem15Format.score(2.0), "2")
    }

    func testFeatureSettingsItem15Cache() async {
        let cache = FeatureSettingsItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem16Normalize() {
        let items = [FeatureSettingsItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem16(id: 2, title: " ", score: 9), FeatureSettingsItem16(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem16SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem16MergeAndCodable() throws {
        let merged = FeatureSettingsItem16Rules.merge([FeatureSettingsItem16(id: 1, title: "old")], [FeatureSettingsItem16(id: 1, title: "new"), FeatureSettingsItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem16Format.decode(FeatureSettingsItem16Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem16Format.score(2.0), "2")
    }

    func testFeatureSettingsItem16Cache() async {
        let cache = FeatureSettingsItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem17Normalize() {
        let items = [FeatureSettingsItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem17(id: 2, title: " ", score: 9), FeatureSettingsItem17(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem17SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem17MergeAndCodable() throws {
        let merged = FeatureSettingsItem17Rules.merge([FeatureSettingsItem17(id: 1, title: "old")], [FeatureSettingsItem17(id: 1, title: "new"), FeatureSettingsItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem17Format.decode(FeatureSettingsItem17Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem17Format.score(2.0), "2")
    }

    func testFeatureSettingsItem17Cache() async {
        let cache = FeatureSettingsItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
