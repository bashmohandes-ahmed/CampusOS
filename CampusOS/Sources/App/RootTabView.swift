import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Home", systemImage: "square.grid.2x2") }
            CoursesView()
                .tabItem { Label("Courses", systemImage: "book.closed") }
            ScheduleView()
                .tabItem { Label("Schedule", systemImage: "calendar") }
            TasksView()
                .tabItem { Label("Tasks", systemImage: "checkmark.circle") }
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape") }
        }
        .tint(.indigo)
    }
}
