import XCTest
@testable import Feature

final class FeatureGeneratedTests2: XCTestCase {
    func testFeatureItem12Normalize() {
        let items = [FeatureItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem12(id: 2, title: " ", score: 9), FeatureItem12(id: 3, title: "A", score: 2)]
        let result = FeatureItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem12SummaryAndPage() {
        let items = (0..<10).map { FeatureItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem12MergeAndCodable() throws {
        let merged = FeatureItem12Rules.merge([FeatureItem12(id: 1, title: "old")], [FeatureItem12(id: 1, title: "new"), FeatureItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem12Format.decode(FeatureItem12Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem12Format.score(2.0), "2")
    }

    func testFeatureItem12Cache() async {
        let cache = FeatureItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem13Normalize() {
        let items = [FeatureItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem13(id: 2, title: " ", score: 9), FeatureItem13(id: 3, title: "A", score: 2)]
        let result = FeatureItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem13SummaryAndPage() {
        let items = (0..<10).map { FeatureItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem13MergeAndCodable() throws {
        let merged = FeatureItem13Rules.merge([FeatureItem13(id: 1, title: "old")], [FeatureItem13(id: 1, title: "new"), FeatureItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem13Format.decode(FeatureItem13Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem13Format.score(2.0), "2")
    }

    func testFeatureItem13Cache() async {
        let cache = FeatureItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem14Normalize() {
        let items = [FeatureItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem14(id: 2, title: " ", score: 9), FeatureItem14(id: 3, title: "A", score: 2)]
        let result = FeatureItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem14SummaryAndPage() {
        let items = (0..<10).map { FeatureItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem14MergeAndCodable() throws {
        let merged = FeatureItem14Rules.merge([FeatureItem14(id: 1, title: "old")], [FeatureItem14(id: 1, title: "new"), FeatureItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem14Format.decode(FeatureItem14Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem14Format.score(2.0), "2")
    }

    func testFeatureItem14Cache() async {
        let cache = FeatureItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem15Normalize() {
        let items = [FeatureItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem15(id: 2, title: " ", score: 9), FeatureItem15(id: 3, title: "A", score: 2)]
        let result = FeatureItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem15SummaryAndPage() {
        let items = (0..<10).map { FeatureItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem15MergeAndCodable() throws {
        let merged = FeatureItem15Rules.merge([FeatureItem15(id: 1, title: "old")], [FeatureItem15(id: 1, title: "new"), FeatureItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem15Format.decode(FeatureItem15Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem15Format.score(2.0), "2")
    }

    func testFeatureItem15Cache() async {
        let cache = FeatureItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem16Normalize() {
        let items = [FeatureItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem16(id: 2, title: " ", score: 9), FeatureItem16(id: 3, title: "A", score: 2)]
        let result = FeatureItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem16SummaryAndPage() {
        let items = (0..<10).map { FeatureItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem16MergeAndCodable() throws {
        let merged = FeatureItem16Rules.merge([FeatureItem16(id: 1, title: "old")], [FeatureItem16(id: 1, title: "new"), FeatureItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem16Format.decode(FeatureItem16Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem16Format.score(2.0), "2")
    }

    func testFeatureItem16Cache() async {
        let cache = FeatureItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureItem17Normalize() {
        let items = [FeatureItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureItem17(id: 2, title: " ", score: 9), FeatureItem17(id: 3, title: "A", score: 2)]
        let result = FeatureItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureItem17SummaryAndPage() {
        let items = (0..<10).map { FeatureItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureItem17MergeAndCodable() throws {
        let merged = FeatureItem17Rules.merge([FeatureItem17(id: 1, title: "old")], [FeatureItem17(id: 1, title: "new"), FeatureItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureItem17Format.decode(FeatureItem17Format.encode(merged)), merged)
        XCTAssertEqual(FeatureItem17Format.score(2.0), "2")
    }

    func testFeatureItem17Cache() async {
        let cache = FeatureItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
