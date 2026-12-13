import XCTest
@testable import FeatureProfile

final class FeatureProfileGeneratedTests3: XCTestCase {
    func testFeatureProfileItem18Normalize() {
        let items = [FeatureProfileItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem18(id: 2, title: " ", score: 9), FeatureProfileItem18(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem18SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem18MergeAndCodable() throws {
        let merged = FeatureProfileItem18Rules.merge([FeatureProfileItem18(id: 1, title: "old")], [FeatureProfileItem18(id: 1, title: "new"), FeatureProfileItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem18Format.decode(FeatureProfileItem18Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem18Format.score(2.0), "2")
    }

    func testFeatureProfileItem18Cache() async {
        let cache = FeatureProfileItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem19Normalize() {
        let items = [FeatureProfileItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem19(id: 2, title: " ", score: 9), FeatureProfileItem19(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem19SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem19MergeAndCodable() throws {
        let merged = FeatureProfileItem19Rules.merge([FeatureProfileItem19(id: 1, title: "old")], [FeatureProfileItem19(id: 1, title: "new"), FeatureProfileItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem19Format.decode(FeatureProfileItem19Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem19Format.score(2.0), "2")
    }

    func testFeatureProfileItem19Cache() async {
        let cache = FeatureProfileItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem20Normalize() {
        let items = [FeatureProfileItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem20(id: 2, title: " ", score: 9), FeatureProfileItem20(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem20SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem20MergeAndCodable() throws {
        let merged = FeatureProfileItem20Rules.merge([FeatureProfileItem20(id: 1, title: "old")], [FeatureProfileItem20(id: 1, title: "new"), FeatureProfileItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem20Format.decode(FeatureProfileItem20Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem20Format.score(2.0), "2")
    }

    func testFeatureProfileItem20Cache() async {
        let cache = FeatureProfileItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem21Normalize() {
        let items = [FeatureProfileItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem21(id: 2, title: " ", score: 9), FeatureProfileItem21(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem21SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem21MergeAndCodable() throws {
        let merged = FeatureProfileItem21Rules.merge([FeatureProfileItem21(id: 1, title: "old")], [FeatureProfileItem21(id: 1, title: "new"), FeatureProfileItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem21Format.decode(FeatureProfileItem21Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem21Format.score(2.0), "2")
    }

    func testFeatureProfileItem21Cache() async {
        let cache = FeatureProfileItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem22Normalize() {
        let items = [FeatureProfileItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem22(id: 2, title: " ", score: 9), FeatureProfileItem22(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem22SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem22MergeAndCodable() throws {
        let merged = FeatureProfileItem22Rules.merge([FeatureProfileItem22(id: 1, title: "old")], [FeatureProfileItem22(id: 1, title: "new"), FeatureProfileItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem22Format.decode(FeatureProfileItem22Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem22Format.score(2.0), "2")
    }

    func testFeatureProfileItem22Cache() async {
        let cache = FeatureProfileItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem23Normalize() {
        let items = [FeatureProfileItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem23(id: 2, title: " ", score: 9), FeatureProfileItem23(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem23SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem23MergeAndCodable() throws {
        let merged = FeatureProfileItem23Rules.merge([FeatureProfileItem23(id: 1, title: "old")], [FeatureProfileItem23(id: 1, title: "new"), FeatureProfileItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem23Format.decode(FeatureProfileItem23Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem23Format.score(2.0), "2")
    }

    func testFeatureProfileItem23Cache() async {
        let cache = FeatureProfileItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
