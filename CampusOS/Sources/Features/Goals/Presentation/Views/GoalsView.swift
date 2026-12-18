import SwiftUI
struct GoalsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Goals",
                systemImage: "square.grid.2x2",
                description: Text("Academic goals and milestones. Add and manage your goals here.")
            )
            .navigationTitle("Goals")
        }
    }
}
