import Testing
@testable import CampusOS

struct GPATests {
    @Test func calculatesAverage() {
        #expect(GPA.calculate(points: [4.0, 3.0, 2.0]) == 3.0)
    }

    @Test func emptyGradesReturnZero() {
        #expect(GPA.calculate(points: []) == 0)
    }

    @Test func outOfScaleAndNonFinitePointsAreIgnored() {
        #expect(GPA.calculate(points: [4.0, 5.0, -1.0, .nan, .infinity]) == 4.0)
        #expect(GPA.calculate(points: [9.0]) == 0)
    }

    @Test func weightedGPAUsesCredits() {
        // A (4.0) x 3cr + B (3.0) x 1cr = 15/4 = 3.75
        let gpa = GPA.weightedCalculate(courses: [
            (points: 4.0, credits: 3),
            (points: 3.0, credits: 1)
        ])
        #expect(gpa == 3.75)
    }

    @Test func weightedGPAIgnoresInvalidCourses() {
        let gpa = GPA.weightedCalculate(courses: [
            (points: 4.0, credits: 3),
            (points: 3.0, credits: 0),
            (points: 9.0, credits: 3),
            (points: .nan, credits: 2)
        ])
        #expect(gpa == 4.0)
        #expect(GPA.weightedCalculate(courses: []) == 0)
    }
}
