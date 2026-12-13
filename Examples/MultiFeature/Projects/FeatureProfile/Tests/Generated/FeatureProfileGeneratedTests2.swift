import XCTest
@testable import FeatureProfile

final class FeatureProfileGeneratedTests2: XCTestCase {
    func testFeatureProfileItem12Normalize() {
        let items = [FeatureProfileItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem12(id: 2, title: " ", score: 9), FeatureProfileItem12(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem12SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem12MergeAndCodable() throws {
        let merged = FeatureProfileItem12Rules.merge([FeatureProfileItem12(id: 1, title: "old")], [FeatureProfileItem12(id: 1, title: "new"), FeatureProfileItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem12Format.decode(FeatureProfileItem12Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem12Format.score(2.0), "2")
    }

    func testFeatureProfileItem12Cache() async {
        let cache = FeatureProfileItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem13Normalize() {
        let items = [FeatureProfileItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem13(id: 2, title: " ", score: 9), FeatureProfileItem13(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem13SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem13MergeAndCodable() throws {
        let merged = FeatureProfileItem13Rules.merge([FeatureProfileItem13(id: 1, title: "old")], [FeatureProfileItem13(id: 1, title: "new"), FeatureProfileItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem13Format.decode(FeatureProfileItem13Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem13Format.score(2.0), "2")
    }

    func testFeatureProfileItem13Cache() async {
        let cache = FeatureProfileItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem14Normalize() {
        let items = [FeatureProfileItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem14(id: 2, title: " ", score: 9), FeatureProfileItem14(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem14SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem14MergeAndCodable() throws {
        let merged = FeatureProfileItem14Rules.merge([FeatureProfileItem14(id: 1, title: "old")], [FeatureProfileItem14(id: 1, title: "new"), FeatureProfileItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem14Format.decode(FeatureProfileItem14Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem14Format.score(2.0), "2")
    }

    func testFeatureProfileItem14Cache() async {
        let cache = FeatureProfileItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem15Normalize() {
        let items = [FeatureProfileItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem15(id: 2, title: " ", score: 9), FeatureProfileItem15(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem15SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem15MergeAndCodable() throws {
        let merged = FeatureProfileItem15Rules.merge([FeatureProfileItem15(id: 1, title: "old")], [FeatureProfileItem15(id: 1, title: "new"), FeatureProfileItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem15Format.decode(FeatureProfileItem15Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem15Format.score(2.0), "2")
    }

    func testFeatureProfileItem15Cache() async {
        let cache = FeatureProfileItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem16Normalize() {
        let items = [FeatureProfileItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem16(id: 2, title: " ", score: 9), FeatureProfileItem16(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem16SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem16MergeAndCodable() throws {
        let merged = FeatureProfileItem16Rules.merge([FeatureProfileItem16(id: 1, title: "old")], [FeatureProfileItem16(id: 1, title: "new"), FeatureProfileItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem16Format.decode(FeatureProfileItem16Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem16Format.score(2.0), "2")
    }

    func testFeatureProfileItem16Cache() async {
        let cache = FeatureProfileItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureProfileItem17Normalize() {
        let items = [FeatureProfileItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureProfileItem17(id: 2, title: " ", score: 9), FeatureProfileItem17(id: 3, title: "A", score: 2)]
        let result = FeatureProfileItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureProfileItem17SummaryAndPage() {
        let items = (0..<10).map { FeatureProfileItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureProfileItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureProfileItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureProfileItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureProfileItem17MergeAndCodable() throws {
        let merged = FeatureProfileItem17Rules.merge([FeatureProfileItem17(id: 1, title: "old")], [FeatureProfileItem17(id: 1, title: "new"), FeatureProfileItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureProfileItem17Format.decode(FeatureProfileItem17Format.encode(merged)), merged)
        XCTAssertEqual(FeatureProfileItem17Format.score(2.0), "2")
    }

    func testFeatureProfileItem17Cache() async {
        let cache = FeatureProfileItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureProfileItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
