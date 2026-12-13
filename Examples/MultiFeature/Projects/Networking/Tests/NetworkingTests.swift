import XCTest
@testable import Networking

final class NetworkingTests: XCTestCase {
    func testName() { XCTAssertEqual(Networking.name, "Networking") }
}
