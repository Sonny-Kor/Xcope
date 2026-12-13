import XCTest
@testable import Networking

final class NetworkingGeneratedTests3: XCTestCase {
    func testNetworkingItem18Normalize() {
        let items = [NetworkingItem18(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem18(id: 2, title: " ", score: 9), NetworkingItem18(id: 3, title: "A", score: 2)]
        let result = NetworkingItem18Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem18SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem18(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem18Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem18Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem18Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem18MergeAndCodable() throws {
        let merged = NetworkingItem18Rules.merge([NetworkingItem18(id: 1, title: "old")], [NetworkingItem18(id: 1, title: "new"), NetworkingItem18(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem18Format.decode(NetworkingItem18Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem18Format.score(2.0), "2")
    }

    func testNetworkingItem18Cache() async {
        let cache = NetworkingItem18Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem18(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem19Normalize() {
        let items = [NetworkingItem19(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem19(id: 2, title: " ", score: 9), NetworkingItem19(id: 3, title: "A", score: 2)]
        let result = NetworkingItem19Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem19SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem19(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem19Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem19Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem19Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem19MergeAndCodable() throws {
        let merged = NetworkingItem19Rules.merge([NetworkingItem19(id: 1, title: "old")], [NetworkingItem19(id: 1, title: "new"), NetworkingItem19(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem19Format.decode(NetworkingItem19Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem19Format.score(2.0), "2")
    }

    func testNetworkingItem19Cache() async {
        let cache = NetworkingItem19Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem19(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem20Normalize() {
        let items = [NetworkingItem20(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem20(id: 2, title: " ", score: 9), NetworkingItem20(id: 3, title: "A", score: 2)]
        let result = NetworkingItem20Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem20SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem20(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem20Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem20Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem20Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem20MergeAndCodable() throws {
        let merged = NetworkingItem20Rules.merge([NetworkingItem20(id: 1, title: "old")], [NetworkingItem20(id: 1, title: "new"), NetworkingItem20(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem20Format.decode(NetworkingItem20Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem20Format.score(2.0), "2")
    }

    func testNetworkingItem20Cache() async {
        let cache = NetworkingItem20Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem20(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem21Normalize() {
        let items = [NetworkingItem21(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem21(id: 2, title: " ", score: 9), NetworkingItem21(id: 3, title: "A", score: 2)]
        let result = NetworkingItem21Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem21SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem21(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem21Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem21Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem21Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem21MergeAndCodable() throws {
        let merged = NetworkingItem21Rules.merge([NetworkingItem21(id: 1, title: "old")], [NetworkingItem21(id: 1, title: "new"), NetworkingItem21(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem21Format.decode(NetworkingItem21Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem21Format.score(2.0), "2")
    }

    func testNetworkingItem21Cache() async {
        let cache = NetworkingItem21Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem21(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem22Normalize() {
        let items = [NetworkingItem22(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem22(id: 2, title: " ", score: 9), NetworkingItem22(id: 3, title: "A", score: 2)]
        let result = NetworkingItem22Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem22SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem22(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem22Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem22Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem22Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem22MergeAndCodable() throws {
        let merged = NetworkingItem22Rules.merge([NetworkingItem22(id: 1, title: "old")], [NetworkingItem22(id: 1, title: "new"), NetworkingItem22(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem22Format.decode(NetworkingItem22Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem22Format.score(2.0), "2")
    }

    func testNetworkingItem22Cache() async {
        let cache = NetworkingItem22Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem22(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }

    func testNetworkingItem23Normalize() {
        let items = [NetworkingItem23(id: 1, title: "  B ", tags: ["x", "x"], score: 1), NetworkingItem23(id: 2, title: " ", score: 9), NetworkingItem23(id: 3, title: "A", score: 2)]
        let result = NetworkingItem23Rules.normalize(items)
        XCTAssertEqual(result.map(\.id), [3, 1])
        XCTAssertEqual(result.last?.title, "b")
        XCTAssertEqual(result.last?.tags, ["x"])
    }

    func testNetworkingItem23SummaryAndPage() {
        let items = (0..<10).map { NetworkingItem23(id: $0, title: "t\($0)", tags: [$0.isMultiple(of: 2) ? "even" : "odd"], score: Double($0)) }
        XCTAssertEqual(NetworkingItem23Rules.summary(items)["even"], 4)
        XCTAssertEqual(NetworkingItem23Rules.page(items, size: 4, index: 2).map(\.id), [8, 9])
        XCTAssertTrue(NetworkingItem23Rules.page(items, size: 4, index: 3).isEmpty)
    }

    func testNetworkingItem23MergeAndCodable() throws {
        let merged = NetworkingItem23Rules.merge([NetworkingItem23(id: 1, title: "old")], [NetworkingItem23(id: 1, title: "new"), NetworkingItem23(id: 2, title: "two")])
        XCTAssertEqual(merged.map(\.title), ["new", "two"])
        XCTAssertEqual(try NetworkingItem23Format.decode(NetworkingItem23Format.encode(merged)), merged)
        XCTAssertEqual(NetworkingItem23Format.score(2.0), "2")
    }

    func testNetworkingItem23Cache() async {
        let cache = NetworkingItem23Cache(limit: 2)
        for id in 1...3 { await cache.insert(NetworkingItem23(id: id, title: "\(id)")) }
        let count = await cache.count
        let first = await cache.value(for: 1)
        XCTAssertEqual(count, 2)
        XCTAssertNil(first)
    }
}
