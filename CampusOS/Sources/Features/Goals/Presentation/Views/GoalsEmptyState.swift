import SwiftUI
struct GoalsEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your goals will appear here."))
    }
}
