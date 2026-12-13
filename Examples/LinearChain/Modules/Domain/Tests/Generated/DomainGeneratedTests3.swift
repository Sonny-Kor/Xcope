import XCTest
@testable import Domain

final class DomainGeneratedTests3: XCTestCase {
    func testDomainItem18Normalize() {
        let items = [DomainItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem18(id: 2, title: " ", score: 9), DomainItem18(id: 3, title: "A", score: 2)]
        let result = DomainItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem18SummaryAndPage() {
        let items = (0..<10).map { DomainItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem18MergeAndCodable() throws {
        let merged = DomainItem18Rules.merge([DomainItem18(id: 1, title: "old")], [DomainItem18(id: 1, title: "new"), DomainItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem18Format.decode(DomainItem18Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem18Format.score(2.0), "2")
    }

    func testDomainItem18Cache() async {
        let cache = DomainItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem19Normalize() {
        let items = [DomainItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem19(id: 2, title: " ", score: 9), DomainItem19(id: 3, title: "A", score: 2)]
        let result = DomainItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem19SummaryAndPage() {
        let items = (0..<10).map { DomainItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem19MergeAndCodable() throws {
        let merged = DomainItem19Rules.merge([DomainItem19(id: 1, title: "old")], [DomainItem19(id: 1, title: "new"), DomainItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem19Format.decode(DomainItem19Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem19Format.score(2.0), "2")
    }

    func testDomainItem19Cache() async {
        let cache = DomainItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem20Normalize() {
        let items = [DomainItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem20(id: 2, title: " ", score: 9), DomainItem20(id: 3, title: "A", score: 2)]
        let result = DomainItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem20SummaryAndPage() {
        let items = (0..<10).map { DomainItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem20MergeAndCodable() throws {
        let merged = DomainItem20Rules.merge([DomainItem20(id: 1, title: "old")], [DomainItem20(id: 1, title: "new"), DomainItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem20Format.decode(DomainItem20Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem20Format.score(2.0), "2")
    }

    func testDomainItem20Cache() async {
        let cache = DomainItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem21Normalize() {
        let items = [DomainItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem21(id: 2, title: " ", score: 9), DomainItem21(id: 3, title: "A", score: 2)]
        let result = DomainItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem21SummaryAndPage() {
        let items = (0..<10).map { DomainItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem21MergeAndCodable() throws {
        let merged = DomainItem21Rules.merge([DomainItem21(id: 1, title: "old")], [DomainItem21(id: 1, title: "new"), DomainItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem21Format.decode(DomainItem21Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem21Format.score(2.0), "2")
    }

    func testDomainItem21Cache() async {
        let cache = DomainItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem22Normalize() {
        let items = [DomainItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem22(id: 2, title: " ", score: 9), DomainItem22(id: 3, title: "A", score: 2)]
        let result = DomainItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem22SummaryAndPage() {
        let items = (0..<10).map { DomainItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem22MergeAndCodable() throws {
        let merged = DomainItem22Rules.merge([DomainItem22(id: 1, title: "old")], [DomainItem22(id: 1, title: "new"), DomainItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem22Format.decode(DomainItem22Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem22Format.score(2.0), "2")
    }

    func testDomainItem22Cache() async {
        let cache = DomainItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem23Normalize() {
        let items = [DomainItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem23(id: 2, title: " ", score: 9), DomainItem23(id: 3, title: "A", score: 2)]
        let result = DomainItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem23SummaryAndPage() {
        let items = (0..<10).map { DomainItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem23MergeAndCodable() throws {
        let merged = DomainItem23Rules.merge([DomainItem23(id: 1, title: "old")], [DomainItem23(id: 1, title: "new"), DomainItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem23Format.decode(DomainItem23Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem23Format.score(2.0), "2")
    }

    func testDomainItem23Cache() async {
        let cache = DomainItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
