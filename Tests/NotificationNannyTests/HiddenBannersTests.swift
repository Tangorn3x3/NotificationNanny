import Testing
@testable import NotificationNannyCore

@Suite("Hidden banners")
struct HiddenBannersTests {

    @Test func remembersEveryHiddenBanner() {
        var hidden = HiddenBanners()
        hidden.insert("a")
        hidden.insert("b")
        #expect(hidden.contains("a"))
        #expect(hidden.contains("b"))
        #expect(!hidden.contains("c"))
    }

    @Test func forgetsOnlyTheOldestPastTheLimit() {
        var hidden = HiddenBanners(limit: 2)
        for id in ["a", "b", "b", "c"] { hidden.insert(id) }
        #expect(!hidden.contains("a"))
        #expect(hidden.contains("b"))
        #expect(hidden.contains("c"))
    }
}
