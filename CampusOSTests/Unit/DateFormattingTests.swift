import Foundation
import Testing
@testable import CampusOS

struct DateFormattingTests {
    @Test func safeCollectionSubscriptReturnsNilOutOfBounds() {
        let values = [10, 20]
        #expect(values[safe: 5] == nil)
        #expect(values[safe: 1] == 20)
    }

    @Test func safeCollectionSubscriptRejectsNegativeIndex() {
        let values = [10, 20]
        #expect(values[safe: -1] == nil)
        #expect([Int]()[safe: 0] == nil)
    }

    @Test func shortDateIsNonEmptyAndOmitsTime() {
        let text = DateFormatting.shortDate(Date(timeIntervalSince1970: 0))
        #expect(!text.isEmpty)
        #expect(!text.contains(":"))
    }

    @Test func startOfStudyWeekIsNotAfterTheDate() {
        let now = Date()
        let start = now.startOfStudyWeek
        #expect(start <= now)
        // Same week: the start is less than 7 days before the date.
        #expect(now.timeIntervalSince(start) < 7 * 24 * 60 * 60)
        // Idempotent: the start of the week is its own start.
        #expect(start.startOfStudyWeek == start)
    }
}
