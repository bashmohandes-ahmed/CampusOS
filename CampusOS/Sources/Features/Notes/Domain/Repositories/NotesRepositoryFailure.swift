import Foundation
enum NotesRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
