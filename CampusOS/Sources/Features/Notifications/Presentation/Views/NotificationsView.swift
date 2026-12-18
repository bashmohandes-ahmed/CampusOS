import SwiftUI
struct NotificationsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Notifications",
                systemImage: "square.grid.2x2",
                description: Text("Reminder preferences and notification rules. Add and manage your notifications here.")
            )
            .navigationTitle("Notifications")
        }
    }
}
