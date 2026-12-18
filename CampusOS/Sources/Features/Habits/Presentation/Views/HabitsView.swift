import SwiftUI
struct HabitsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Habits",
                systemImage: "square.grid.2x2",
                description: Text("Daily study habit tracking. Add and manage your habits here.")
            )
            .navigationTitle("Habits")
        }
    }
}
