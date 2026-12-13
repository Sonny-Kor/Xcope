import XCTest
@testable import FeatureSettings

final class FeatureSettingsTests: XCTestCase {
    func testName() { XCTAssertEqual(FeatureSettings.name, "FeatureSettings") }
}
