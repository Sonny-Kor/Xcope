import XCTest
@testable import FeatureHome

final class FeatureHomeGeneratedTests3: XCTestCase {
    func testFeatureHomeItem18Normalize() {
        let items = [FeatureHomeItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem18(id: 2, title: " ", score: 9), FeatureHomeItem18(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem18SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem18MergeAndCodable() throws {
        let merged = FeatureHomeItem18Rules.merge([FeatureHomeItem18(id: 1, title: "old")], [FeatureHomeItem18(id: 1, title: "new"), FeatureHomeItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem18Format.decode(FeatureHomeItem18Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem18Format.score(2.0), "2")
    }

    func testFeatureHomeItem18Cache() async {
        let cache = FeatureHomeItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem19Normalize() {
        let items = [FeatureHomeItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem19(id: 2, title: " ", score: 9), FeatureHomeItem19(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem19SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem19MergeAndCodable() throws {
        let merged = FeatureHomeItem19Rules.merge([FeatureHomeItem19(id: 1, title: "old")], [FeatureHomeItem19(id: 1, title: "new"), FeatureHomeItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem19Format.decode(FeatureHomeItem19Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem19Format.score(2.0), "2")
    }

    func testFeatureHomeItem19Cache() async {
        let cache = FeatureHomeItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem20Normalize() {
        let items = [FeatureHomeItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem20(id: 2, title: " ", score: 9), FeatureHomeItem20(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem20SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem20MergeAndCodable() throws {
        let merged = FeatureHomeItem20Rules.merge([FeatureHomeItem20(id: 1, title: "old")], [FeatureHomeItem20(id: 1, title: "new"), FeatureHomeItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem20Format.decode(FeatureHomeItem20Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem20Format.score(2.0), "2")
    }

    func testFeatureHomeItem20Cache() async {
        let cache = FeatureHomeItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem21Normalize() {
        let items = [FeatureHomeItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem21(id: 2, title: " ", score: 9), FeatureHomeItem21(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem21SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem21MergeAndCodable() throws {
        let merged = FeatureHomeItem21Rules.merge([FeatureHomeItem21(id: 1, title: "old")], [FeatureHomeItem21(id: 1, title: "new"), FeatureHomeItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem21Format.decode(FeatureHomeItem21Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem21Format.score(2.0), "2")
    }

    func testFeatureHomeItem21Cache() async {
        let cache = FeatureHomeItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem22Normalize() {
        let items = [FeatureHomeItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem22(id: 2, title: " ", score: 9), FeatureHomeItem22(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem22SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem22MergeAndCodable() throws {
        let merged = FeatureHomeItem22Rules.merge([FeatureHomeItem22(id: 1, title: "old")], [FeatureHomeItem22(id: 1, title: "new"), FeatureHomeItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem22Format.decode(FeatureHomeItem22Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem22Format.score(2.0), "2")
    }

    func testFeatureHomeItem22Cache() async {
        let cache = FeatureHomeItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem23Normalize() {
        let items = [FeatureHomeItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem23(id: 2, title: " ", score: 9), FeatureHomeItem23(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem23SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem23MergeAndCodable() throws {
        let merged = FeatureHomeItem23Rules.merge([FeatureHomeItem23(id: 1, title: "old")], [FeatureHomeItem23(id: 1, title: "new"), FeatureHomeItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem23Format.decode(FeatureHomeItem23Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem23Format.score(2.0), "2")
    }

    func testFeatureHomeItem23Cache() async {
        let cache = FeatureHomeItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
