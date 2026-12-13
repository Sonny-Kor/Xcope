import Testing
@testable import FeatureSetting

@Test func host() { #expect(!SettingViewModel().host.isEmpty) }
