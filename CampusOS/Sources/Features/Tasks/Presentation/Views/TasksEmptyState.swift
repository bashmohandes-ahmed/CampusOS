import SwiftUI
struct TasksEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your tasks will appear here."))
    }
}
