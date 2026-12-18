import Foundation
import SwiftData

@Model
final class CourseItem {
    var name: String
    var code: String
    var creditHours: Int

    init(name: String, code: String, creditHours: Int = 3) {
        self.name = name
        self.code = code
        self.creditHours = creditHours
    }
}
