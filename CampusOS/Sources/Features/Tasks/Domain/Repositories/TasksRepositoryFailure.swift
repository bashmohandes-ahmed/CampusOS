import Foundation
enum TasksRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
