import Foundation
enum GradesRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
