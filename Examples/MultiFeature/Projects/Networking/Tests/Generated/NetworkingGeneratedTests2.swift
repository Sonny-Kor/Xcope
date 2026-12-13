import XCTest
@testable import Networking

final class NetworkingGeneratedTests2: XCTestCase {
    func testNetworkingItem12Normalize() {
        let items = [NetworkingItem12(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem12(id: 2, title: " ", score: 9), NetworkingItem12(id: 3, title: "A", score: 2)]
        let result = NetworkingItem12Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem12SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem12(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem12Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem12Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem12Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem12MergeAndCodable() throws {
        let merged = NetworkingItem12Rules.merge([NetworkingItem12(id: 1, title: "old")], [NetworkingItem12(id: 1, title: "new"), NetworkingItem12(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem12Format.decode(NetworkingItem12Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem12Format.score(2.0), "2")
    }

    func testNetworkingItem12Cache() async {
        let cache = NetworkingItem12Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem12(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem13Normalize() {
        let items = [NetworkingItem13(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem13(id: 2, title: " ", score: 9), NetworkingItem13(id: 3, title: "A", score: 2)]
        let result = NetworkingItem13Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem13SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem13(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem13Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem13Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem13Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem13MergeAndCodable() throws {
        let merged = NetworkingItem13Rules.merge([NetworkingItem13(id: 1, title: "old")], [NetworkingItem13(id: 1, title: "new"), NetworkingItem13(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem13Format.decode(NetworkingItem13Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem13Format.score(2.0), "2")
    }

    func testNetworkingItem13Cache() async {
        let cache = NetworkingItem13Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem13(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem14Normalize() {
        let items = [NetworkingItem14(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem14(id: 2, title: " ", score: 9), NetworkingItem14(id: 3, title: "A", score: 2)]
        let result = NetworkingItem14Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem14SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem14(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem14Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem14Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem14Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem14MergeAndCodable() throws {
        let merged = NetworkingItem14Rules.merge([NetworkingItem14(id: 1, title: "old")], [NetworkingItem14(id: 1, title: "new"), NetworkingItem14(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem14Format.decode(NetworkingItem14Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem14Format.score(2.0), "2")
    }

    func testNetworkingItem14Cache() async {
        let cache = NetworkingItem14Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem14(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem15Normalize() {
        let items = [NetworkingItem15(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem15(id: 2, title: " ", score: 9), NetworkingItem15(id: 3, title: "A", score: 2)]
        let result = NetworkingItem15Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem15SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem15(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem15Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem15Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem15Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem15MergeAndCodable() throws {
        let merged = NetworkingItem15Rules.merge([NetworkingItem15(id: 1, title: "old")], [NetworkingItem15(id: 1, title: "new"), NetworkingItem15(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem15Format.decode(NetworkingItem15Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem15Format.score(2.0), "2")
    }

    func testNetworkingItem15Cache() async {
        let cache = NetworkingItem15Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem15(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem16Normalize() {
        let items = [NetworkingItem16(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem16(id: 2, title: " ", score: 9), NetworkingItem16(id: 3, title: "A", score: 2)]
        let result = NetworkingItem16Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem16SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem16(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem16Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem16Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem16Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem16MergeAndCodable() throws {
        let merged = NetworkingItem16Rules.merge([NetworkingItem16(id: 1, title: "old")], [NetworkingItem16(id: 1, title: "new"), NetworkingItem16(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem16Format.decode(NetworkingItem16Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem16Format.score(2.0), "2")
    }

    func testNetworkingItem16Cache() async {
        let cache = NetworkingItem16Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem16(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem17Normalize() {
        let items = [NetworkingItem17(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem17(id: 2, title: " ", score: 9), NetworkingItem17(id: 3, title: "A", score: 2)]
        let result = NetworkingItem17Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem17SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem17(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem17Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem17Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem17Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem17MergeAndCodable() throws {
        let merged = NetworkingItem17Rules.merge([NetworkingItem17(id: 1, title: "old")], [NetworkingItem17(id: 1, title: "new"), NetworkingItem17(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem17Format.decode(NetworkingItem17Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem17Format.score(2.0), "2")
    }

    func testNetworkingItem17Cache() async {
        let cache = NetworkingItem17Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem17(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
