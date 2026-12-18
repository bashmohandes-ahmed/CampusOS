import Foundation
import SwiftData

@Model
final class StudyNote {
    var title: String
    var bodyText: String
    var updatedAt: Date

    init(title: String, bodyText: String = "") {
        self.title = title
        self.bodyText = bodyText
        self.updatedAt = .now
    }
}
