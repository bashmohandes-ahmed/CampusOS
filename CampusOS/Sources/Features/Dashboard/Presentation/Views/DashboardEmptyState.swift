import SwiftUI
struct DashboardEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your dashboard will appear here."))
    }
}
