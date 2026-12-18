import SwiftUI
import SwiftData

@main
struct CampusOSApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
        .modelContainer(for: [TaskItem.self, CourseItem.self, StudyNote.self])
    }
}
