import XCTest
@testable import Core

final class CoreTests: XCTestCase {
    func testName() { XCTAssertEqual(Core.name, "Core") }
}
