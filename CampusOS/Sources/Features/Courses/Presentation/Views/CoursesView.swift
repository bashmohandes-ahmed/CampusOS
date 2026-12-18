import SwiftUI
import SwiftData

struct CoursesView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \CourseItem.name) private var courses: [CourseItem]
    @State private var name = ""
    @State private var code = ""

    var body: some View {
        NavigationStack {
            List {
                Section("Add a course") {
                    TextField("Course name", text: $name)
                    TextField("Course code", text: $code)
                    Button("Save course", action: addCourse)
                        .disabled(name.isEmpty || code.isEmpty)
                }
                Section("Your courses") {
                    ForEach(courses) { course in
                        VStack(alignment: .leading) {
                            Text(course.name)
                            Text(course.code).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                    .onDelete { offsets in
                        offsets.map { courses[$0] }.forEach(context.delete)
                    }
                }
            }
            .navigationTitle("Courses")
        }
    }

    private func addCourse() {
        context.insert(CourseItem(name: name, code: code))
        name = ""
        code = ""
    }
}
