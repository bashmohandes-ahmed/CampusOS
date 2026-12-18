import SwiftUI
import SwiftData

struct TasksView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \TaskItem.dueDate) private var tasks: [TaskItem]
    @State private var title = ""
    @State private var dueDate = Date.now

    var body: some View {
        NavigationStack {
            List {
                Section("Add a task") {
                    TextField("Assignment or task name", text: $title)
                    DatePicker("Due date", selection: $dueDate, displayedComponents: .date)
                    Button("Add task", action: addTask)
                        .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                Section("Your tasks") {
                    if tasks.isEmpty {
                        ContentUnavailableView("No tasks yet", systemImage: "checkmark.circle",
                                               description: Text("Add your first assignment above."))
                    }
                    ForEach(tasks) { task in
                        HStack {
                            Button {
                                task.isCompleted.toggle()
                            } label: {
                                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                            }
                            .buttonStyle(.plain)
                            VStack(alignment: .leading) {
                                Text(task.title)
                                    .strikethrough(task.isCompleted)
                                Text(DateFormatting.shortDate(task.dueDate))
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    }
                    .onDelete(perform: deleteTasks)
                }
            }
            .navigationTitle("Tasks")
        }
    }

    private func addTask() {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else { return }
        context.insert(TaskItem(title: cleanTitle, dueDate: dueDate))
        title = ""
    }

    private func deleteTasks(at offsets: IndexSet) {
        offsets.map { tasks[$0] }.forEach(context.delete)
    }
}
