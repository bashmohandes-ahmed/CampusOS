import Foundation
actor ScheduleRepositoryCache {
    private var lastRefresh: Date?
    func markRefreshed(at date: Date = .now) { lastRefresh = date }
    func isStale(maxAge: TimeInterval = 300) -> Bool {
        guard let lastRefresh else { return true }
        return Date().timeIntervalSince(lastRefresh) > maxAge
    }
}
