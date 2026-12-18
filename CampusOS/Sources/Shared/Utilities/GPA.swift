import Foundation

enum GPA {
    static func calculate(points: [Double]) -> Double {
        guard !points.isEmpty else { return 0 }
        return points.reduce(0, +) / Double(points.count)
    }
}
