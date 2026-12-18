import Foundation
actor HabitsLocalRepository {
    private var storage: [HabitsEntity] = []
    func fetchAll() -> [HabitsEntity] { storage }
    func save(_ entity: HabitsEntity) { storage.append(entity) }
}
