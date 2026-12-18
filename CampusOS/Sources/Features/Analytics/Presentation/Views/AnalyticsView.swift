import SwiftUI
struct AnalyticsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Analytics",
                systemImage: "square.grid.2x2",
                description: Text("Study performance insights. Add and manage your analytics here.")
            )
            .navigationTitle("Analytics")
        }
    }
}
