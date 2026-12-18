import Foundation
enum HabitsRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
