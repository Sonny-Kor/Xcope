import Testing
@testable import SampleApp

@Test func appName() { #expect(AppInfo.name == "SampleApp") }
