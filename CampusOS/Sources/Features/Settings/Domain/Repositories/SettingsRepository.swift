import Foundation
protocol SettingsRepository {
    func fetchAll() async throws -> [SettingsEntity]
    func save(_ entity: SettingsEntity) async throws
}
