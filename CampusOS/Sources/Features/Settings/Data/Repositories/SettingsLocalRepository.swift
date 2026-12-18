import Foundation
actor SettingsLocalRepository {
    private var storage: [SettingsEntity] = []
    func fetchAll() -> [SettingsEntity] { storage }
    func save(_ entity: SettingsEntity) { storage.append(entity) }
}
