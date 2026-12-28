import SwiftUI
struct NotificationsBadge: View {
    let text: String
    var body: some View {
        Text(text.uppercased())
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 9)
            .padding(.vertical, 5)
            .background(AppColors.accent.opacity(0.12), in: Capsule())
    }
}
