import Foundation

extension Date {
    var startOfStudyWeek: Date {
        Calendar.current.dateInterval(of: .weekOfYear, for: self)?.start ?? self
    }
}
