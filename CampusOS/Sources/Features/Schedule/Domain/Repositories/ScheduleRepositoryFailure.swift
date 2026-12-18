import Foundation
enum ScheduleRepositoryFailure: Error {
    case notFound
    case persistenceFailed
}
