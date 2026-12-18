import Foundation
protocol AnalyticsRepository {
    func fetchAll() async throws -> [AnalyticsEntity]
    func save(_ entity: AnalyticsEntity) async throws
}
