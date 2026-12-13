import XCTest
@testable import Domain

final class DomainTests: XCTestCase {
    func testName() { XCTAssertEqual(Domain.name, "Domain") }
}
