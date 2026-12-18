import Foundation
struct NotesUseCase {
    func execute(input: String) -> String {
        input.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
