import SwiftUI

struct ScheduleView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView("Build your weekly schedule",
                                   systemImage: "calendar",
                                   description: Text("Add course sessions and study blocks in the next iteration."))
                .navigationTitle("Schedule")
        }
    }
}
