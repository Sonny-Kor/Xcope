import XCTest
@testable import FeatureHome

final class FeatureHomeGeneratedTests2: XCTestCase {
    func testFeatureHomeItem12Normalize() {
        let items = [FeatureHomeItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem12(id: 2, title: " ", score: 9), FeatureHomeItem12(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem12SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem12MergeAndCodable() throws {
        let merged = FeatureHomeItem12Rules.merge([FeatureHomeItem12(id: 1, title: "old")], [FeatureHomeItem12(id: 1, title: "new"), FeatureHomeItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem12Format.decode(FeatureHomeItem12Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem12Format.score(2.0), "2")
    }

    func testFeatureHomeItem12Cache() async {
        let cache = FeatureHomeItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem13Normalize() {
        let items = [FeatureHomeItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem13(id: 2, title: " ", score: 9), FeatureHomeItem13(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem13SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem13MergeAndCodable() throws {
        let merged = FeatureHomeItem13Rules.merge([FeatureHomeItem13(id: 1, title: "old")], [FeatureHomeItem13(id: 1, title: "new"), FeatureHomeItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem13Format.decode(FeatureHomeItem13Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem13Format.score(2.0), "2")
    }

    func testFeatureHomeItem13Cache() async {
        let cache = FeatureHomeItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem14Normalize() {
        let items = [FeatureHomeItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem14(id: 2, title: " ", score: 9), FeatureHomeItem14(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem14SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem14MergeAndCodable() throws {
        let merged = FeatureHomeItem14Rules.merge([FeatureHomeItem14(id: 1, title: "old")], [FeatureHomeItem14(id: 1, title: "new"), FeatureHomeItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem14Format.decode(FeatureHomeItem14Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem14Format.score(2.0), "2")
    }

    func testFeatureHomeItem14Cache() async {
        let cache = FeatureHomeItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem15Normalize() {
        let items = [FeatureHomeItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem15(id: 2, title: " ", score: 9), FeatureHomeItem15(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem15SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem15MergeAndCodable() throws {
        let merged = FeatureHomeItem15Rules.merge([FeatureHomeItem15(id: 1, title: "old")], [FeatureHomeItem15(id: 1, title: "new"), FeatureHomeItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem15Format.decode(FeatureHomeItem15Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem15Format.score(2.0), "2")
    }

    func testFeatureHomeItem15Cache() async {
        let cache = FeatureHomeItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem16Normalize() {
        let items = [FeatureHomeItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem16(id: 2, title: " ", score: 9), FeatureHomeItem16(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem16SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem16MergeAndCodable() throws {
        let merged = FeatureHomeItem16Rules.merge([FeatureHomeItem16(id: 1, title: "old")], [FeatureHomeItem16(id: 1, title: "new"), FeatureHomeItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem16Format.decode(FeatureHomeItem16Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem16Format.score(2.0), "2")
    }

    func testFeatureHomeItem16Cache() async {
        let cache = FeatureHomeItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testFeatureHomeItem17Normalize() {
        let items = [FeatureHomeItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), FeatureHomeItem17(id: 2, title: " ", score: 9), FeatureHomeItem17(id: 3, title: "A", score: 2)]
        let result = FeatureHomeItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testFeatureHomeItem17SummaryAndPage() {
        let items = (0..<10).map { FeatureHomeItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(FeatureHomeItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(FeatureHomeItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(FeatureHomeItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testFeatureHomeItem17MergeAndCodable() throws {
        let merged = FeatureHomeItem17Rules.merge([FeatureHomeItem17(id: 1, title: "old")], [FeatureHomeItem17(id: 1, title: "new"), FeatureHomeItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try FeatureHomeItem17Format.decode(FeatureHomeItem17Format.encode(merged)), merged)
        XCTAssertEqual(FeatureHomeItem17Format.score(2.0), "2")
    }

    func testFeatureHomeItem17Cache() async {
        let cache = FeatureHomeItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(FeatureHomeItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
