import SwiftUI
struct NotesEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your notes will appear here."))
    }
}
