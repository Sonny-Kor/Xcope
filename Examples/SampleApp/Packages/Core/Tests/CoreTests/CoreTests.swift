import Testing
@testable import Core

@Test func endpoint() { #expect(UserService().endpoint().hasSuffix("/users")) }
