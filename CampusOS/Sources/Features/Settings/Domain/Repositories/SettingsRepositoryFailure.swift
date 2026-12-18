import Foundation
enum SettingsRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
