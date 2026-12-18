import Foundation
import SwiftData

@Model
final class TaskItem {
    var title: String
    var details: String
    var dueDate: Date
    var isCompleted: Bool
    var createdAt: Date

    init(title: String, details: String = "", dueDate: Date = .now) {
        self.title = title
        self.details = details
        self.dueDate = dueDate
        self.isCompleted = false
        self.createdAt = .now
    }
}
