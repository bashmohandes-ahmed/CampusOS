import Foundation
enum GoalsRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
