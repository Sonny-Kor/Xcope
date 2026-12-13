import XCTest
@testable import DesignSystem

final class DesignSystemGeneratedTests3: XCTestCase {
    func testDesignSystemItem18Normalize() {
        let items = [DesignSystemItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem18(id: 2, title: " ", score: 9), DesignSystemItem18(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem18SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem18MergeAndCodable() throws {
        let merged = DesignSystemItem18Rules.merge([DesignSystemItem18(id: 1, title: "old")], [DesignSystemItem18(id: 1, title: "new"), DesignSystemItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem18Format.decode(DesignSystemItem18Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem18Format.score(2.0), "2")
    }

    func testDesignSystemItem18Cache() async {
        let cache = DesignSystemItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem19Normalize() {
        let items = [DesignSystemItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem19(id: 2, title: " ", score: 9), DesignSystemItem19(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem19SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem19MergeAndCodable() throws {
        let merged = DesignSystemItem19Rules.merge([DesignSystemItem19(id: 1, title: "old")], [DesignSystemItem19(id: 1, title: "new"), DesignSystemItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem19Format.decode(DesignSystemItem19Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem19Format.score(2.0), "2")
    }

    func testDesignSystemItem19Cache() async {
        let cache = DesignSystemItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem20Normalize() {
        let items = [DesignSystemItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem20(id: 2, title: " ", score: 9), DesignSystemItem20(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem20SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem20MergeAndCodable() throws {
        let merged = DesignSystemItem20Rules.merge([DesignSystemItem20(id: 1, title: "old")], [DesignSystemItem20(id: 1, title: "new"), DesignSystemItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem20Format.decode(DesignSystemItem20Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem20Format.score(2.0), "2")
    }

    func testDesignSystemItem20Cache() async {
        let cache = DesignSystemItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem21Normalize() {
        let items = [DesignSystemItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem21(id: 2, title: " ", score: 9), DesignSystemItem21(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem21SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem21MergeAndCodable() throws {
        let merged = DesignSystemItem21Rules.merge([DesignSystemItem21(id: 1, title: "old")], [DesignSystemItem21(id: 1, title: "new"), DesignSystemItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem21Format.decode(DesignSystemItem21Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem21Format.score(2.0), "2")
    }

    func testDesignSystemItem21Cache() async {
        let cache = DesignSystemItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem22Normalize() {
        let items = [DesignSystemItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem22(id: 2, title: " ", score: 9), DesignSystemItem22(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem22SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem22MergeAndCodable() throws {
        let merged = DesignSystemItem22Rules.merge([DesignSystemItem22(id: 1, title: "old")], [DesignSystemItem22(id: 1, title: "new"), DesignSystemItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem22Format.decode(DesignSystemItem22Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem22Format.score(2.0), "2")
    }

    func testDesignSystemItem22Cache() async {
        let cache = DesignSystemItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem23Normalize() {
        let items = [DesignSystemItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem23(id: 2, title: " ", score: 9), DesignSystemItem23(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem23SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem23MergeAndCodable() throws {
        let merged = DesignSystemItem23Rules.merge([DesignSystemItem23(id: 1, title: "old")], [DesignSystemItem23(id: 1, title: "new"), DesignSystemItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem23Format.decode(DesignSystemItem23Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem23Format.score(2.0), "2")
    }

    func testDesignSystemItem23Cache() async {
        let cache = DesignSystemItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
