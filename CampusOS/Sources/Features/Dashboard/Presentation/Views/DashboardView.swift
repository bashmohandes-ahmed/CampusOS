import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query(sort: \TaskItem.dueDate) private var tasks: [TaskItem]
    @Query private var courses: [CourseItem]

    private var pendingTasks: [TaskItem] { tasks.filter { !$0.isCompleted } }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    SectionCard(title: "Your semester at a glance") {
                        HStack {
                            metric("Courses", value: "\(courses.count)", symbol: "book")
                            Spacer()
                            metric("Pending tasks", value: "\(pendingTasks.count)", symbol: "checklist")
                        }
                    }
                    SectionCard(title: "Upcoming tasks") {
                        if pendingTasks.isEmpty {
                            Text("You're all caught up. Add a task to get started.")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(pendingTasks.prefix(4)) { task in
                                HStack {
                                    Text(task.title)
                                    Spacer()
                                    Text(DateFormatting.shortDate(task.dueDate))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    SectionCard(title: "Quick start") {
                        Text("Use the tabs to manage courses, your schedule, and assignments.")
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("CampusOS")
        }
    }

    private func metric(_ title: String, value: String, symbol: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(title, systemImage: symbol).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.title.bold())
        }
    }
}
