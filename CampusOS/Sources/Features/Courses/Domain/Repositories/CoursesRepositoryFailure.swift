import Foundation
enum CoursesRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
