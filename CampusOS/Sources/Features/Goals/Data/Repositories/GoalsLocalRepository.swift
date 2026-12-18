import Foundation
actor GoalsLocalRepository {
    private var storage: [GoalsEntity] = []
    func fetchAll() -> [GoalsEntity] { storage }
    func save(_ entity: GoalsEntity) { storage.append(entity) }
}
