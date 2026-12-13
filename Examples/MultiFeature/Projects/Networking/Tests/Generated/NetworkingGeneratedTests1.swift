import XCTest
@testable import Networking

final class NetworkingGeneratedTests1: XCTestCase {
    func testNetworkingItem6Normalize() {
        let items = [NetworkingItem6(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem6(id: 2, title: " ", score: 9), NetworkingItem6(id: 3, title: "A", score: 2)]
        let result = NetworkingItem6Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem6SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem6(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem6Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem6Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem6Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem6MergeAndCodable() throws {
        let merged = NetworkingItem6Rules.merge([NetworkingItem6(id: 1, title: "old")], [NetworkingItem6(id: 1, title: "new"), NetworkingItem6(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem6Format.decode(NetworkingItem6Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem6Format.score(2.0), "2")
    }

    func testNetworkingItem6Cache() async {
        let cache = NetworkingItem6Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem6(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem7Normalize() {
        let items = [NetworkingItem7(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem7(id: 2, title: " ", score: 9), NetworkingItem7(id: 3, title: "A", score: 2)]
        let result = NetworkingItem7Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem7SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem7(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem7Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem7Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem7Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem7MergeAndCodable() throws {
        let merged = NetworkingItem7Rules.merge([NetworkingItem7(id: 1, title: "old")], [NetworkingItem7(id: 1, title: "new"), NetworkingItem7(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem7Format.decode(NetworkingItem7Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem7Format.score(2.0), "2")
    }

    func testNetworkingItem7Cache() async {
        let cache = NetworkingItem7Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem7(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem8Normalize() {
        let items = [NetworkingItem8(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem8(id: 2, title: " ", score: 9), NetworkingItem8(id: 3, title: "A", score: 2)]
        let result = NetworkingItem8Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem8SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem8(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem8Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem8Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem8Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem8MergeAndCodable() throws {
        let merged = NetworkingItem8Rules.merge([NetworkingItem8(id: 1, title: "old")], [NetworkingItem8(id: 1, title: "new"), NetworkingItem8(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem8Format.decode(NetworkingItem8Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem8Format.score(2.0), "2")
    }

    func testNetworkingItem8Cache() async {
        let cache = NetworkingItem8Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem8(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem9Normalize() {
        let items = [NetworkingItem9(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem9(id: 2, title: " ", score: 9), NetworkingItem9(id: 3, title: "A", score: 2)]
        let result = NetworkingItem9Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem9SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem9(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem9Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem9Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem9Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem9MergeAndCodable() throws {
        let merged = NetworkingItem9Rules.merge([NetworkingItem9(id: 1, title: "old")], [NetworkingItem9(id: 1, title: "new"), NetworkingItem9(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem9Format.decode(NetworkingItem9Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem9Format.score(2.0), "2")
    }

    func testNetworkingItem9Cache() async {
        let cache = NetworkingItem9Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem9(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem10Normalize() {
        let items = [NetworkingItem10(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem10(id: 2, title: " ", score: 9), NetworkingItem10(id: 3, title: "A", score: 2)]
        let result = NetworkingItem10Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem10SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem10(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem10Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem10Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem10Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem10MergeAndCodable() throws {
        let merged = NetworkingItem10Rules.merge([NetworkingItem10(id: 1, title: "old")], [NetworkingItem10(id: 1, title: "new"), NetworkingItem10(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem10Format.decode(NetworkingItem10Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem10Format.score(2.0), "2")
    }

    func testNetworkingItem10Cache() async {
        let cache = NetworkingItem10Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem10(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem11Normalize() {
        let items = [NetworkingItem11(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem11(id: 2, title: " ", score: 9), NetworkingItem11(id: 3, title: "A", score: 2)]
        let result = NetworkingItem11Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem11SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem11(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem11Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem11Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem11Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem11MergeAndCodable() throws {
        let merged = NetworkingItem11Rules.merge([NetworkingItem11(id: 1, title: "old")], [NetworkingItem11(id: 1, title: "new"), NetworkingItem11(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem11Format.decode(NetworkingItem11Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem11Format.score(2.0), "2")
    }

    func testNetworkingItem11Cache() async {
        let cache = NetworkingItem11Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem11(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
