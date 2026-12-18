import SwiftUI
struct AnalyticsEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your analytics will appear here."))
    }
}
