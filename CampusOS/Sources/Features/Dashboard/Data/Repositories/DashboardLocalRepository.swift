import Foundation
actor DashboardLocalRepository {
    private var storage: [DashboardEntity] = []
    func fetchAll() -> [DashboardEntity] { storage }
    func save(_ entity: DashboardEntity) { storage.append(entity) }
}
