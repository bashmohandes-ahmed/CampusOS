import SwiftUI
struct ExamsEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your exams will appear here."))
    }
}
