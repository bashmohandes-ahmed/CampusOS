import SwiftUI
struct GradesEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your grades will appear here."))
    }
}
