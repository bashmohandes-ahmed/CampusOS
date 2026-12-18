import Foundation
protocol DashboardRepository {
    func fetchAll() async throws -> [DashboardEntity]
    func save(_ entity: DashboardEntity) async throws
}
