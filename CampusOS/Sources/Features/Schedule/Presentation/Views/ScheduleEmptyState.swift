import SwiftUI
struct ScheduleEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your schedule will appear here."))
    }
}
