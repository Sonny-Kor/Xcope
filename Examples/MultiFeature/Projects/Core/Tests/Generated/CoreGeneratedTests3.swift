import XCTest
@testable import Core

final class CoreGeneratedTests3: XCTestCase {
    func testCoreItem18Normalize() {
        let items = [CoreItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem18(id: 2, title: " ", score: 9), CoreItem18(id: 3, title: "A", score: 2)]
        let result = CoreItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem18SummaryAndPage() {
        let items = (0..<10).map { CoreItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem18MergeAndCodable() throws {
        let merged = CoreItem18Rules.merge([CoreItem18(id: 1, title: "old")], [CoreItem18(id: 1, title: "new"), CoreItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem18Format.decode(CoreItem18Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem18Format.score(2.0), "2")
    }

    func testCoreItem18Cache() async {
        let cache = CoreItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem19Normalize() {
        let items = [CoreItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem19(id: 2, title: " ", score: 9), CoreItem19(id: 3, title: "A", score: 2)]
        let result = CoreItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem19SummaryAndPage() {
        let items = (0..<10).map { CoreItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem19MergeAndCodable() throws {
        let merged = CoreItem19Rules.merge([CoreItem19(id: 1, title: "old")], [CoreItem19(id: 1, title: "new"), CoreItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem19Format.decode(CoreItem19Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem19Format.score(2.0), "2")
    }

    func testCoreItem19Cache() async {
        let cache = CoreItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem20Normalize() {
        let items = [CoreItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem20(id: 2, title: " ", score: 9), CoreItem20(id: 3, title: "A", score: 2)]
        let result = CoreItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem20SummaryAndPage() {
        let items = (0..<10).map { CoreItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem20MergeAndCodable() throws {
        let merged = CoreItem20Rules.merge([CoreItem20(id: 1, title: "old")], [CoreItem20(id: 1, title: "new"), CoreItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem20Format.decode(CoreItem20Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem20Format.score(2.0), "2")
    }

    func testCoreItem20Cache() async {
        let cache = CoreItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem21Normalize() {
        let items = [CoreItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem21(id: 2, title: " ", score: 9), CoreItem21(id: 3, title: "A", score: 2)]
        let result = CoreItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem21SummaryAndPage() {
        let items = (0..<10).map { CoreItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem21MergeAndCodable() throws {
        let merged = CoreItem21Rules.merge([CoreItem21(id: 1, title: "old")], [CoreItem21(id: 1, title: "new"), CoreItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem21Format.decode(CoreItem21Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem21Format.score(2.0), "2")
    }

    func testCoreItem21Cache() async {
        let cache = CoreItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem22Normalize() {
        let items = [CoreItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem22(id: 2, title: " ", score: 9), CoreItem22(id: 3, title: "A", score: 2)]
        let result = CoreItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem22SummaryAndPage() {
        let items = (0..<10).map { CoreItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem22MergeAndCodable() throws {
        let merged = CoreItem22Rules.merge([CoreItem22(id: 1, title: "old")], [CoreItem22(id: 1, title: "new"), CoreItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem22Format.decode(CoreItem22Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem22Format.score(2.0), "2")
    }

    func testCoreItem22Cache() async {
        let cache = CoreItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testCoreItem23Normalize() {
        let items = [CoreItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), CoreItem23(id: 2, title: " ", score: 9), CoreItem23(id: 3, title: "A", score: 2)]
        let result = CoreItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testCoreItem23SummaryAndPage() {
        let items = (0..<10).map { CoreItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(CoreItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(CoreItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(CoreItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testCoreItem23MergeAndCodable() throws {
        let merged = CoreItem23Rules.merge([CoreItem23(id: 1, title: "old")], [CoreItem23(id: 1, title: "new"), CoreItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try CoreItem23Format.decode(CoreItem23Format.encode(merged)), merged)
        XCTAssertEqual(CoreItem23Format.score(2.0), "2")
    }

    func testCoreItem23Cache() async {
        let cache = CoreItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(CoreItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
