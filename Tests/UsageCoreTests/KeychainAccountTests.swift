import Foundation
import Testing

@testable import UsageCore

@Suite struct KeychainAccountTests {
    private let old = Date(timeIntervalSince1970: 1_000)
    private let new = Date(timeIntervalSince1970: 2_000)

    @Test func prefersTheCurrentUserOverAStrayItemListedFirst() {
        #expect(
            Keychain.preferredAccount(
                among: [("unknown", new), ("alice", old)], userName: "alice") == "alice")
    }

    @Test func fallsBackToTheMostRecentlyWritten() {
        #expect(
            Keychain.preferredAccount(
                among: [("a", old), ("b", new), ("c", nil)], userName: "alice") == "b")
    }

    @Test func noItemsMeansNoAccount() {
        #expect(Keychain.preferredAccount(among: [], userName: "alice") == nil)
    }
}
