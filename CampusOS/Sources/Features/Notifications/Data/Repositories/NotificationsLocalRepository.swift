import Foundation
actor NotificationsLocalRepository {
    private var storage: [NotificationsEntity] = []
    func fetchAll() -> [NotificationsEntity] { storage }
    func save(_ entity: NotificationsEntity) { storage.append(entity) }
}
