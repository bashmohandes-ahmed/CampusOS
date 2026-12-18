import Foundation
enum DashboardRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
