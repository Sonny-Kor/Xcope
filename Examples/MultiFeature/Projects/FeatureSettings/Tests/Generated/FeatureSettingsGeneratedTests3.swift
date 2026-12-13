import XCTest
@testable import FeatureSettings

final class FeatureSettingsGeneratedTests3: XCTestCase {
    func testFeatureSettingsItem18Normalize() {
        let items = [FeatureSettingsItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem18(id: 2, title: " ", score: 9), FeatureSettingsItem18(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem18SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem18MergeAndCodable() throws {
        let merged = FeatureSettingsItem18Rules.merge([FeatureSettingsItem18(id: 1, title: "old")], [FeatureSettingsItem18(id: 1, title: "new"), FeatureSettingsItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem18Format.decode(FeatureSettingsItem18Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem18Format.score(2.0), "2")
    }

    func testFeatureSettingsItem18Cache() async {
        let cache = FeatureSettingsItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem19Normalize() {
        let items = [FeatureSettingsItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem19(id: 2, title: " ", score: 9), FeatureSettingsItem19(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem19SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem19MergeAndCodable() throws {
        let merged = FeatureSettingsItem19Rules.merge([FeatureSettingsItem19(id: 1, title: "old")], [FeatureSettingsItem19(id: 1, title: "new"), FeatureSettingsItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem19Format.decode(FeatureSettingsItem19Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem19Format.score(2.0), "2")
    }

    func testFeatureSettingsItem19Cache() async {
        let cache = FeatureSettingsItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem20Normalize() {
        let items = [FeatureSettingsItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem20(id: 2, title: " ", score: 9), FeatureSettingsItem20(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem20SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem20MergeAndCodable() throws {
        let merged = FeatureSettingsItem20Rules.merge([FeatureSettingsItem20(id: 1, title: "old")], [FeatureSettingsItem20(id: 1, title: "new"), FeatureSettingsItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem20Format.decode(FeatureSettingsItem20Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem20Format.score(2.0), "2")
    }

    func testFeatureSettingsItem20Cache() async {
        let cache = FeatureSettingsItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem21Normalize() {
        let items = [FeatureSettingsItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem21(id: 2, title: " ", score: 9), FeatureSettingsItem21(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem21SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem21MergeAndCodable() throws {
        let merged = FeatureSettingsItem21Rules.merge([FeatureSettingsItem21(id: 1, title: "old")], [FeatureSettingsItem21(id: 1, title: "new"), FeatureSettingsItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem21Format.decode(FeatureSettingsItem21Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem21Format.score(2.0), "2")
    }

    func testFeatureSettingsItem21Cache() async {
        let cache = FeatureSettingsItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem22Normalize() {
        let items = [FeatureSettingsItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem22(id: 2, title: " ", score: 9), FeatureSettingsItem22(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem22SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem22MergeAndCodable() throws {
        let merged = FeatureSettingsItem22Rules.merge([FeatureSettingsItem22(id: 1, title: "old")], [FeatureSettingsItem22(id: 1, title: "new"), FeatureSettingsItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem22Format.decode(FeatureSettingsItem22Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem22Format.score(2.0), "2")
    }

    func testFeatureSettingsItem22Cache() async {
        let cache = FeatureSettingsItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureSettingsItem23Normalize() {
        let items = [FeatureSettingsItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureSettingsItem23(id: 2, title: " ", score: 9), FeatureSettingsItem23(id: 3, title: "A", score: 2)]
        let result = FeatureSettingsItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureSettingsItem23SummaryAndPage() {
        let items = (0..<10).map { FeatureSettingsItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureSettingsItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureSettingsItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureSettingsItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureSettingsItem23MergeAndCodable() throws {
        let merged = FeatureSettingsItem23Rules.merge([FeatureSettingsItem23(id: 1, title: "old")], [FeatureSettingsItem23(id: 1, title: "new"), FeatureSettingsItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureSettingsItem23Format.decode(FeatureSettingsItem23Format.encode(merged)), merged)
        XCTAssertEqual(FeatureSettingsItem23Format.score(2.0), "2")
    }

    func testFeatureSettingsItem23Cache() async {
        let cache = FeatureSettingsItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureSettingsItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
