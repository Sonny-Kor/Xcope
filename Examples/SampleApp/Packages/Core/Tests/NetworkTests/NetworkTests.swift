import Testing
@testable import Network

@Test func baseURL() { #expect(APIClient().baseURL().hasPrefix("https")) }
