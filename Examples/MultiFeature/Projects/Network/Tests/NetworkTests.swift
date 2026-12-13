import XCTest
@testable import Network

final class NetworkTests: XCTestCase {
    func testName() { XCTAssertEqual(Network.name, "Network") }
}
