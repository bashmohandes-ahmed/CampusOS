import Foundation
enum NotificationsRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
