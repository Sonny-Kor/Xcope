import XCTest
@testable import Networking

final class NetworkingGeneratedTests0: XCTestCase {
    func testNetworkingItem0Normalize() {
        let items = [NetworkingItem0(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem0(id: 2, title: " ", score: 9), NetworkingItem0(id: 3, title: "A", score: 2)]
        let result = NetworkingItem0Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem0SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem0(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem0Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem0Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem0Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem0MergeAndCodable() throws {
        let merged = NetworkingItem0Rules.merge([NetworkingItem0(id: 1, title: "old")], [NetworkingItem0(id: 1, title: "new"), NetworkingItem0(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem0Format.decode(NetworkingItem0Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem0Format.score(2.0), "2")
    }

    func testNetworkingItem0Cache() async {
        let cache = NetworkingItem0Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem0(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem1Normalize() {
        let items = [NetworkingItem1(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem1(id: 2, title: " ", score: 9), NetworkingItem1(id: 3, title: "A", score: 2)]
        let result = NetworkingItem1Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem1SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem1(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem1Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem1Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem1Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem1MergeAndCodable() throws {
        let merged = NetworkingItem1Rules.merge([NetworkingItem1(id: 1, title: "old")], [NetworkingItem1(id: 1, title: "new"), NetworkingItem1(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem1Format.decode(NetworkingItem1Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem1Format.score(2.0), "2")
    }

    func testNetworkingItem1Cache() async {
        let cache = NetworkingItem1Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem1(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem2Normalize() {
        let items = [NetworkingItem2(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem2(id: 2, title: " ", score: 9), NetworkingItem2(id: 3, title: "A", score: 2)]
        let result = NetworkingItem2Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem2SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem2(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem2Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem2Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem2Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem2MergeAndCodable() throws {
        let merged = NetworkingItem2Rules.merge([NetworkingItem2(id: 1, title: "old")], [NetworkingItem2(id: 1, title: "new"), NetworkingItem2(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem2Format.decode(NetworkingItem2Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem2Format.score(2.0), "2")
    }

    func testNetworkingItem2Cache() async {
        let cache = NetworkingItem2Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem2(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem3Normalize() {
        let items = [NetworkingItem3(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem3(id: 2, title: " ", score: 9), NetworkingItem3(id: 3, title: "A", score: 2)]
        let result = NetworkingItem3Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem3SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem3(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem3Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem3Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem3Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem3MergeAndCodable() throws {
        let merged = NetworkingItem3Rules.merge([NetworkingItem3(id: 1, title: "old")], [NetworkingItem3(id: 1, title: "new"), NetworkingItem3(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem3Format.decode(NetworkingItem3Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem3Format.score(2.0), "2")
    }

    func testNetworkingItem3Cache() async {
        let cache = NetworkingItem3Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem3(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem4Normalize() {
        let items = [NetworkingItem4(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem4(id: 2, title: " ", score: 9), NetworkingItem4(id: 3, title: "A", score: 2)]
        let result = NetworkingItem4Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem4SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem4(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem4Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem4Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem4Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem4MergeAndCodable() throws {
        let merged = NetworkingItem4Rules.merge([NetworkingItem4(id: 1, title: "old")], [NetworkingItem4(id: 1, title: "new"), NetworkingItem4(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem4Format.decode(NetworkingItem4Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem4Format.score(2.0), "2")
    }

    func testNetworkingItem4Cache() async {
        let cache = NetworkingItem4Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem4(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem5Normalize() {
        let items = [NetworkingItem5(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem5(id: 2, title: " ", score: 9), NetworkingItem5(id: 3, title: "A", score: 2)]
        let result = NetworkingItem5Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem5SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem5(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem5Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem5Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem5Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem5MergeAndCodable() throws {
        let merged = NetworkingItem5Rules.merge([NetworkingItem5(id: 1, title: "old")], [NetworkingItem5(id: 1, title: "new"), NetworkingItem5(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem5Format.decode(NetworkingItem5Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem5Format.score(2.0), "2")
    }

    func testNetworkingItem5Cache() async {
        let cache = NetworkingItem5Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem5(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
