import SwiftUI
struct GradesView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Grades",
                systemImage: "square.grid.2x2",
                description: Text("Grade tracking and GPA calculations. Add and manage your grades here.")
            )
            .navigationTitle("Grades")
        }
    }
}
