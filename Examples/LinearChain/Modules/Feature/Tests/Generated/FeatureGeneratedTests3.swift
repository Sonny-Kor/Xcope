import XCTest
@testable import Feature

final class FeatureGeneratedTests3: XCTestCase {
    func testFeatureItem18Normalize() {
        let items = [FeatureItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem18(id: 2, title: " ", score: 9), FeatureItem18(id: 3, title: "A", score: 2)]
        let result = FeatureItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem18SummaryAndPage() {
        let items = (0..<10).map { FeatureItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem18MergeAndCodable() throws {
        let merged = FeatureItem18Rules.merge([FeatureItem18(id: 1, title: "old")], [FeatureItem18(id: 1, title: "new"), FeatureItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem18Format.decode(FeatureItem18Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem18Format.score(2.0), "2")
    }

    func testFeatureItem18Cache() async {
        let cache = FeatureItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem19Normalize() {
        let items = [FeatureItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem19(id: 2, title: " ", score: 9), FeatureItem19(id: 3, title: "A", score: 2)]
        let result = FeatureItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem19SummaryAndPage() {
        let items = (0..<10).map { FeatureItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem19MergeAndCodable() throws {
        let merged = FeatureItem19Rules.merge([FeatureItem19(id: 1, title: "old")], [FeatureItem19(id: 1, title: "new"), FeatureItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem19Format.decode(FeatureItem19Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem19Format.score(2.0), "2")
    }

    func testFeatureItem19Cache() async {
        let cache = FeatureItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem20Normalize() {
        let items = [FeatureItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem20(id: 2, title: " ", score: 9), FeatureItem20(id: 3, title: "A", score: 2)]
        let result = FeatureItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem20SummaryAndPage() {
        let items = (0..<10).map { FeatureItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem20MergeAndCodable() throws {
        let merged = FeatureItem20Rules.merge([FeatureItem20(id: 1, title: "old")], [FeatureItem20(id: 1, title: "new"), FeatureItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem20Format.decode(FeatureItem20Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem20Format.score(2.0), "2")
    }

    func testFeatureItem20Cache() async {
        let cache = FeatureItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem21Normalize() {
        let items = [FeatureItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem21(id: 2, title: " ", score: 9), FeatureItem21(id: 3, title: "A", score: 2)]
        let result = FeatureItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem21SummaryAndPage() {
        let items = (0..<10).map { FeatureItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem21MergeAndCodable() throws {
        let merged = FeatureItem21Rules.merge([FeatureItem21(id: 1, title: "old")], [FeatureItem21(id: 1, title: "new"), FeatureItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem21Format.decode(FeatureItem21Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem21Format.score(2.0), "2")
    }

    func testFeatureItem21Cache() async {
        let cache = FeatureItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem22Normalize() {
        let items = [FeatureItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem22(id: 2, title: " ", score: 9), FeatureItem22(id: 3, title: "A", score: 2)]
        let result = FeatureItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem22SummaryAndPage() {
        let items = (0..<10).map { FeatureItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem22MergeAndCodable() throws {
        let merged = FeatureItem22Rules.merge([FeatureItem22(id: 1, title: "old")], [FeatureItem22(id: 1, title: "new"), FeatureItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem22Format.decode(FeatureItem22Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem22Format.score(2.0), "2")
    }

    func testFeatureItem22Cache() async {
        let cache = FeatureItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem23Normalize() {
        let items = [FeatureItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem23(id: 2, title: " ", score: 9), FeatureItem23(id: 3, title: "A", score: 2)]
        let result = FeatureItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem23SummaryAndPage() {
        let items = (0..<10).map { FeatureItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem23MergeAndCodable() throws {
        let merged = FeatureItem23Rules.merge([FeatureItem23(id: 1, title: "old")], [FeatureItem23(id: 1, title: "new"), FeatureItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem23Format.decode(FeatureItem23Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem23Format.score(2.0), "2")
    }

    func testFeatureItem23Cache() async {
        let cache = FeatureItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
