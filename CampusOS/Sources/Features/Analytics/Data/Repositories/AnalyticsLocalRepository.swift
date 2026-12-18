import Foundation
actor AnalyticsLocalRepository {
    private var storage: [AnalyticsEntity] = []
    func fetchAll() -> [AnalyticsEntity] { storage }
    func save(_ entity: AnalyticsEntity) { storage.append(entity) }
}
