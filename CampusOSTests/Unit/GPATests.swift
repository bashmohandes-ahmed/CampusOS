import Testing
@testable import CampusOS

struct GPATests {
    @Test func calculatesAverage() {
        #expect(GPA.calculate(points: [4.0, 3.0, 2.0]) == 3.0)
    }

    @Test func emptyGradesReturnZero() {
        #expect(GPA.calculate(points: []) == 0)
    }
}
