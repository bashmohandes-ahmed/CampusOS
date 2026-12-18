import SwiftUI
struct SettingsEmptyState: View {
    var body: some View {
        ContentUnavailableView("Nothing here yet", systemImage: "tray",
                               description: Text("Your settings will appear here."))
    }
}
