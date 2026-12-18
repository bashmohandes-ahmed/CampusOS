import Foundation
enum AnalyticsRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
