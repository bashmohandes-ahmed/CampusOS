import Testing
@testable import CampusOS

struct DateFormattingTests {
    @Test func safeCollectionSubscriptReturnsNilOutOfBounds() {
        let values = [10, 20]
        #expect(values[safe: 5] == nil)
        #expect(values[safe: 1] == 20)
    }
}
