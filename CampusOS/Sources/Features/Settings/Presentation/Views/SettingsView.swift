import SwiftUI

struct SettingsView: View {
    @AppStorage("campusos.notifications.enabled") private var notificationsEnabled = true
    @AppStorage("campusos.appearance") private var appearance = "system"

    var body: some View {
        NavigationStack {
            Form {
                Section("Preferences") {
                    Toggle("Enable reminders", isOn: $notificationsEnabled)
                    Picker("Appearance", selection: $appearance) {
                        Text("System").tag("system")
                        Text("Light").tag("light")
                        Text("Dark").tag("dark")
                    }
                }
                Section("About") {
                    LabeledContent("App", value: "CampusOS")
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Built with", value: "SwiftUI + SwiftData")
                }
            }
            .navigationTitle("Settings")
        }
    }
}
