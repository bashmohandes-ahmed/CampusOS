import SwiftUI
struct NotificationsEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your notifications will appear here."))
    }
}
