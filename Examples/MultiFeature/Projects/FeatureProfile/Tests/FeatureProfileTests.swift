import XCTest
@testable import FeatureProfile

final class FeatureProfileTests: XCTestCase {
    func testName() { XCTAssertEqual(FeatureProfile.name, "FeatureProfile") }
}
