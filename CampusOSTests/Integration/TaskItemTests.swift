import Testing
import SwiftData
@testable import CampusOS

struct TaskItemTests {
    @Test func taskStartsIncomplete() {
        let task = TaskItem(title: "Prepare lab report")
        #expect(task.title == "Prepare lab report")
        #expect(task.isCompleted == false)
    }
}
