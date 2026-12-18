import Foundation
enum ExamsRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
