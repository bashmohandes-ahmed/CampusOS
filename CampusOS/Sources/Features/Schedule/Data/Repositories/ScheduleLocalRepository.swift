import Foundation
actor ScheduleLocalRepository {
    private var storage: [ScheduleEntity] = []
    func fetchAll() -> [ScheduleEntity] { storage }
    func save(_ entity: ScheduleEntity) { storage.append(entity) }
}
