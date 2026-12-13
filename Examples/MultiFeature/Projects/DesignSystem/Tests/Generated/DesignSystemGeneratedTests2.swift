import XCTest
@testable import DesignSystem

final class DesignSystemGeneratedTests2: XCTestCase {
    func testDesignSystemItem12Normalize() {
        let items = [DesignSystemItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem12(id: 2, title: " ", score: 9), DesignSystemItem12(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem12SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem12MergeAndCodable() throws {
        let merged = DesignSystemItem12Rules.merge([DesignSystemItem12(id: 1, title: "old")], [DesignSystemItem12(id: 1, title: "new"), DesignSystemItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem12Format.decode(DesignSystemItem12Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem12Format.score(2.0), "2")
    }

    func testDesignSystemItem12Cache() async {
        let cache = DesignSystemItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem13Normalize() {
        let items = [DesignSystemItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem13(id: 2, title: " ", score: 9), DesignSystemItem13(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem13SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem13MergeAndCodable() throws {
        let merged = DesignSystemItem13Rules.merge([DesignSystemItem13(id: 1, title: "old")], [DesignSystemItem13(id: 1, title: "new"), DesignSystemItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem13Format.decode(DesignSystemItem13Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem13Format.score(2.0), "2")
    }

    func testDesignSystemItem13Cache() async {
        let cache = DesignSystemItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem14Normalize() {
        let items = [DesignSystemItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem14(id: 2, title: " ", score: 9), DesignSystemItem14(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem14SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem14MergeAndCodable() throws {
        let merged = DesignSystemItem14Rules.merge([DesignSystemItem14(id: 1, title: "old")], [DesignSystemItem14(id: 1, title: "new"), DesignSystemItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem14Format.decode(DesignSystemItem14Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem14Format.score(2.0), "2")
    }

    func testDesignSystemItem14Cache() async {
        let cache = DesignSystemItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem15Normalize() {
        let items = [DesignSystemItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem15(id: 2, title: " ", score: 9), DesignSystemItem15(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem15SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem15MergeAndCodable() throws {
        let merged = DesignSystemItem15Rules.merge([DesignSystemItem15(id: 1, title: "old")], [DesignSystemItem15(id: 1, title: "new"), DesignSystemItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem15Format.decode(DesignSystemItem15Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem15Format.score(2.0), "2")
    }

    func testDesignSystemItem15Cache() async {
        let cache = DesignSystemItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem16Normalize() {
        let items = [DesignSystemItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem16(id: 2, title: " ", score: 9), DesignSystemItem16(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem16SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem16MergeAndCodable() throws {
        let merged = DesignSystemItem16Rules.merge([DesignSystemItem16(id: 1, title: "old")], [DesignSystemItem16(id: 1, title: "new"), DesignSystemItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem16Format.decode(DesignSystemItem16Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem16Format.score(2.0), "2")
    }

    func testDesignSystemItem16Cache() async {
        let cache = DesignSystemItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testDesignSystemItem17Normalize() {
        let items = [DesignSystemItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), DesignSystemItem17(id: 2, title: " ", score: 9), DesignSystemItem17(id: 3, title: "A", score: 2)]
        let result = DesignSystemItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testDesignSystemItem17SummaryAndPage() {
        let items = (0..<10).map { DesignSystemItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(DesignSystemItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(DesignSystemItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(DesignSystemItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testDesignSystemItem17MergeAndCodable() throws {
        let merged = DesignSystemItem17Rules.merge([DesignSystemItem17(id: 1, title: "old")], [DesignSystemItem17(id: 1, title: "new"), DesignSystemItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try DesignSystemItem17Format.decode(DesignSystemItem17Format.encode(merged)), merged)
        XCTAssertEqual(DesignSystemItem17Format.score(2.0), "2")
    }

    func testDesignSystemItem17Cache() async {
        let cache = DesignSystemItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(DesignSystemItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
