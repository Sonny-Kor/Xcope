import XCTest
@testable import Core

final class CoreGeneratedTests2: XCTestCase {
    func testCoreItem12Normalize() {
        let items = [CoreItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem12(id: 2, title: " ", score: 9), CoreItem12(id: 3, title: "A", score: 2)]
        let result = CoreItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem12SummaryAndPage() {
        let items = (0..<10).map { CoreItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem12MergeAndCodable() throws {
        let merged = CoreItem12Rules.merge([CoreItem12(id: 1, title: "old")], [CoreItem12(id: 1, title: "new"), CoreItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem12Format.decode(CoreItem12Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem12Format.score(2.0), "2")
    }

    func testCoreItem12Cache() async {
        let cache = CoreItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem13Normalize() {
        let items = [CoreItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem13(id: 2, title: " ", score: 9), CoreItem13(id: 3, title: "A", score: 2)]
        let result = CoreItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem13SummaryAndPage() {
        let items = (0..<10).map { CoreItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem13MergeAndCodable() throws {
        let merged = CoreItem13Rules.merge([CoreItem13(id: 1, title: "old")], [CoreItem13(id: 1, title: "new"), CoreItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem13Format.decode(CoreItem13Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem13Format.score(2.0), "2")
    }

    func testCoreItem13Cache() async {
        let cache = CoreItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem14Normalize() {
        let items = [CoreItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem14(id: 2, title: " ", score: 9), CoreItem14(id: 3, title: "A", score: 2)]
        let result = CoreItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem14SummaryAndPage() {
        let items = (0..<10).map { CoreItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem14MergeAndCodable() throws {
        let merged = CoreItem14Rules.merge([CoreItem14(id: 1, title: "old")], [CoreItem14(id: 1, title: "new"), CoreItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem14Format.decode(CoreItem14Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem14Format.score(2.0), "2")
    }

    func testCoreItem14Cache() async {
        let cache = CoreItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem15Normalize() {
        let items = [CoreItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem15(id: 2, title: " ", score: 9), CoreItem15(id: 3, title: "A", score: 2)]
        let result = CoreItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem15SummaryAndPage() {
        let items = (0..<10).map { CoreItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem15MergeAndCodable() throws {
        let merged = CoreItem15Rules.merge([CoreItem15(id: 1, title: "old")], [CoreItem15(id: 1, title: "new"), CoreItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem15Format.decode(CoreItem15Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem15Format.score(2.0), "2")
    }

    func testCoreItem15Cache() async {
        let cache = CoreItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem16Normalize() {
        let items = [CoreItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem16(id: 2, title: " ", score: 9), CoreItem16(id: 3, title: "A", score: 2)]
        let result = CoreItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem16SummaryAndPage() {
        let items = (0..<10).map { CoreItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem16MergeAndCodable() throws {
        let merged = CoreItem16Rules.merge([CoreItem16(id: 1, title: "old")], [CoreItem16(id: 1, title: "new"), CoreItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem16Format.decode(CoreItem16Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem16Format.score(2.0), "2")
    }

    func testCoreItem16Cache() async {
        let cache = CoreItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem17Normalize() {
        let items = [CoreItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem17(id: 2, title: " ", score: 9), CoreItem17(id: 3, title: "A", score: 2)]
        let result = CoreItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem17SummaryAndPage() {
        let items = (0..<10).map { CoreItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem17MergeAndCodable() throws {
        let merged = CoreItem17Rules.merge([CoreItem17(id: 1, title: "old")], [CoreItem17(id: 1, title: "new"), CoreItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem17Format.decode(CoreItem17Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem17Format.score(2.0), "2")
    }

    func testCoreItem17Cache() async {
        let cache = CoreItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
