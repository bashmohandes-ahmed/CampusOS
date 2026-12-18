import SwiftUI
struct ExamsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Exams",
                systemImage: "square.grid.2x2",
                description: Text("Exam planning and reminders. Add and manage your exams here.")
            )
            .navigationTitle("Exams")
        }
    }
}
