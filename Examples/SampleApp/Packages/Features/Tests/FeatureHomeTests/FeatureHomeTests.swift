import Testing
@testable import FeatureHome

@Test func title() { #expect(HomeViewModel().title.hasPrefix("Home")) }
