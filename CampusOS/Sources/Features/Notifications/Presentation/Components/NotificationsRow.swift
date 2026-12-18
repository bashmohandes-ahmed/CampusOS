import SwiftUI
struct NotificationsRow: View {
    let title: String
    var body: some View {
        HStack {
            Image(systemName: "circle.grid.2x2")
            Text(title).font(.body)
            Spacer()
        }
        .padding(.vertical, 8)
    }
}
