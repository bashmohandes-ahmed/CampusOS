import SwiftUI
struct NotesView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Notes",
                systemImage: "square.grid.2x2",
                description: Text("Lecture notes and searchable study material. Add and manage your notes here.")
            )
            .navigationTitle("Notes")
        }
    }
}
