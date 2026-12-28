import Foundation
import Testing
import SwiftData
@testable import CampusOS

struct TaskItemTests {
    @Test func taskStartsIncomplete() {
        let task = TaskItem(title: "Prepare lab report")
        #expect(task.title == "Prepare lab report")
        #expect(task.isCompleted == false)
    }

    @Test func taskDefaultsAreSensible() {
        let task = TaskItem(title: "Read chapter 4")
        #expect(task.details.isEmpty)
        #expect(task.createdAt <= .now)
    }

    @Test func taskKeepsExplicitDetailsAndDueDate() {
        let due = Date(timeIntervalSince1970: 1_800_000_000)
        let task = TaskItem(title: "Exam", details: "Chapters 1-5", dueDate: due)
        #expect(task.details == "Chapters 1-5")
        #expect(task.dueDate == due)
    }
}
