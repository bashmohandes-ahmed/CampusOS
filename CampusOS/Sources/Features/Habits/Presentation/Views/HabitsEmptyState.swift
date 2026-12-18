import SwiftUI
struct HabitsEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your habits will appear here."))
    }
}
