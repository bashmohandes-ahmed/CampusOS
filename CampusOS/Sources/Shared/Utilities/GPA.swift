import Foundation

enum GPA {
    /// Highest grade point on the 4.0 scale this app uses.
    static let maxPoints = 4.0

    /// Simple average of grade points. Values outside 0...4 (and
    /// non-finite values) are ignored rather than skewing the result;
    /// returns 0 when nothing valid remains.
    static func calculate(points: [Double]) -> Double {
        let valid = points.filter { $0.isFinite && (0...maxPoints).contains($0) }
        guard !valid.isEmpty else { return 0 }
        return valid.reduce(0, +) / Double(valid.count)
    }

    /// Credit-weighted GPA from (points, credits) pairs. Pairs with
    /// invalid points or non-positive credits are ignored; returns 0
    /// when nothing valid remains.
    static func weightedCalculate(courses: [(points: Double, credits: Double)]) -> Double {
        var weightedSum = 0.0
        var totalCredits = 0.0
        for course in courses
        where course.points.isFinite && (0...maxPoints).contains(course.points)
            && course.credits.isFinite && course.credits > 0 {
            weightedSum += course.points * course.credits
            totalCredits += course.credits
        }
        guard totalCredits > 0 else { return 0 }
        return weightedSum / totalCredits
    }
}
