import SwiftUI
struct CoursesEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your courses will appear here."))
    }
}
