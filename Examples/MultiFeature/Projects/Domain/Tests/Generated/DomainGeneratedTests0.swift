import XCTest
@testable import Domain

final class DomainGeneratedTests0: XCTestCase {
    func testDomainItem0Normalize() {
        let items = [DomainItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem0(id: 2, title: " ", score: 9), DomainItem0(id: 3, title: "A", score: 2)]
        let result = DomainItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem0SummaryAndPage() {
        let items = (0..<10).map { DomainItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem0MergeAndCodable() throws {
        let merged = DomainItem0Rules.merge([DomainItem0(id: 1, title: "old")], [DomainItem0(id: 1, title: "new"), DomainItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem0Format.decode(DomainItem0Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem0Format.score(2.0), "2")
    }

    func testDomainItem0Cache() async {
        let cache = DomainItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem1Normalize() {
        let items = [DomainItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem1(id: 2, title: " ", score: 9), DomainItem1(id: 3, title: "A", score: 2)]
        let result = DomainItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem1SummaryAndPage() {
        let items = (0..<10).map { DomainItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem1MergeAndCodable() throws {
        let merged = DomainItem1Rules.merge([DomainItem1(id: 1, title: "old")], [DomainItem1(id: 1, title: "new"), DomainItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem1Format.decode(DomainItem1Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem1Format.score(2.0), "2")
    }

    func testDomainItem1Cache() async {
        let cache = DomainItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem2Normalize() {
        let items = [DomainItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem2(id: 2, title: " ", score: 9), DomainItem2(id: 3, title: "A", score: 2)]
        let result = DomainItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem2SummaryAndPage() {
        let items = (0..<10).map { DomainItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem2MergeAndCodable() throws {
        let merged = DomainItem2Rules.merge([DomainItem2(id: 1, title: "old")], [DomainItem2(id: 1, title: "new"), DomainItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem2Format.decode(DomainItem2Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem2Format.score(2.0), "2")
    }

    func testDomainItem2Cache() async {
        let cache = DomainItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem3Normalize() {
        let items = [DomainItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem3(id: 2, title: " ", score: 9), DomainItem3(id: 3, title: "A", score: 2)]
        let result = DomainItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem3SummaryAndPage() {
        let items = (0..<10).map { DomainItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem3MergeAndCodable() throws {
        let merged = DomainItem3Rules.merge([DomainItem3(id: 1, title: "old")], [DomainItem3(id: 1, title: "new"), DomainItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem3Format.decode(DomainItem3Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem3Format.score(2.0), "2")
    }

    func testDomainItem3Cache() async {
        let cache = DomainItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem4Normalize() {
        let items = [DomainItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem4(id: 2, title: " ", score: 9), DomainItem4(id: 3, title: "A", score: 2)]
        let result = DomainItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem4SummaryAndPage() {
        let items = (0..<10).map { DomainItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem4MergeAndCodable() throws {
        let merged = DomainItem4Rules.merge([DomainItem4(id: 1, title: "old")], [DomainItem4(id: 1, title: "new"), DomainItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem4Format.decode(DomainItem4Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem4Format.score(2.0), "2")
    }

    func testDomainItem4Cache() async {
        let cache = DomainItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDomainItem5Normalize() {
        let items = [DomainItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DomainItem5(id: 2, title: " ", score: 9), DomainItem5(id: 3, title: "A", score: 2)]
        let result = DomainItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDomainItem5SummaryAndPage() {
        let items = (0..<10).map { DomainItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DomainItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(DomainItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DomainItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDomainItem5MergeAndCodable() throws {
        let merged = DomainItem5Rules.merge([DomainItem5(id: 1, title: "old")], [DomainItem5(id: 1, title: "new"), DomainItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DomainItem5Format.decode(DomainItem5Format.encode(merged)), merged)
        XCTAssertEqual(DomainItem5Format.score(2.0), "2")
    }

    func testDomainItem5Cache() async {
        let cache = DomainItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(DomainItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
