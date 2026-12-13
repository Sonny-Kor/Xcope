import XCTest
@testable import Domain

final class DomainGeneratedTests2: XCTestCase {
    func testDomainItem12Normalize() {
        let items = [DomainItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem12(id: 2, title: " ", score: 9), DomainItem12(id: 3, title: "A", score: 2)]
        let result = DomainItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem12SummaryAndPage() {
        let items = (0..<10).map { DomainItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem12MergeAndCodable() throws {
        let merged = DomainItem12Rules.merge([DomainItem12(id: 1, title: "old")], [DomainItem12(id: 1, title: "new"), DomainItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem12Format.decode(DomainItem12Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem12Format.score(2.0), "2")
    }

    func testDomainItem12Cache() async {
        let cache = DomainItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem13Normalize() {
        let items = [DomainItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem13(id: 2, title: " ", score: 9), DomainItem13(id: 3, title: "A", score: 2)]
        let result = DomainItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem13SummaryAndPage() {
        let items = (0..<10).map { DomainItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem13MergeAndCodable() throws {
        let merged = DomainItem13Rules.merge([DomainItem13(id: 1, title: "old")], [DomainItem13(id: 1, title: "new"), DomainItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem13Format.decode(DomainItem13Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem13Format.score(2.0), "2")
    }

    func testDomainItem13Cache() async {
        let cache = DomainItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem14Normalize() {
        let items = [DomainItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem14(id: 2, title: " ", score: 9), DomainItem14(id: 3, title: "A", score: 2)]
        let result = DomainItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem14SummaryAndPage() {
        let items = (0..<10).map { DomainItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem14MergeAndCodable() throws {
        let merged = DomainItem14Rules.merge([DomainItem14(id: 1, title: "old")], [DomainItem14(id: 1, title: "new"), DomainItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem14Format.decode(DomainItem14Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem14Format.score(2.0), "2")
    }

    func testDomainItem14Cache() async {
        let cache = DomainItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem15Normalize() {
        let items = [DomainItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem15(id: 2, title: " ", score: 9), DomainItem15(id: 3, title: "A", score: 2)]
        let result = DomainItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem15SummaryAndPage() {
        let items = (0..<10).map { DomainItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem15MergeAndCodable() throws {
        let merged = DomainItem15Rules.merge([DomainItem15(id: 1, title: "old")], [DomainItem15(id: 1, title: "new"), DomainItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem15Format.decode(DomainItem15Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem15Format.score(2.0), "2")
    }

    func testDomainItem15Cache() async {
        let cache = DomainItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem16Normalize() {
        let items = [DomainItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem16(id: 2, title: " ", score: 9), DomainItem16(id: 3, title: "A", score: 2)]
        let result = DomainItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem16SummaryAndPage() {
        let items = (0..<10).map { DomainItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem16MergeAndCodable() throws {
        let merged = DomainItem16Rules.merge([DomainItem16(id: 1, title: "old")], [DomainItem16(id: 1, title: "new"), DomainItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem16Format.decode(DomainItem16Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem16Format.score(2.0), "2")
    }

    func testDomainItem16Cache() async {
        let cache = DomainItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem17Normalize() {
        let items = [DomainItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem17(id: 2, title: " ", score: 9), DomainItem17(id: 3, title: "A", score: 2)]
        let result = DomainItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem17SummaryAndPage() {
        let items = (0..<10).map { DomainItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem17MergeAndCodable() throws {
        let merged = DomainItem17Rules.merge([DomainItem17(id: 1, title: "old")], [DomainItem17(id: 1, title: "new"), DomainItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem17Format.decode(DomainItem17Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem17Format.score(2.0), "2")
    }

    func testDomainItem17Cache() async {
        let cache = DomainItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
