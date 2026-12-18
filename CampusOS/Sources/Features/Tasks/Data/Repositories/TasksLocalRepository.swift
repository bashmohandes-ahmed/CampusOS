import Foundation
actor TasksLocalRepository {
    private var storage: [TasksEntity] = []
    func fetchAll() -> [TasksEntity] { storage }
    func save(_ entity: TasksEntity) { storage.append(entity) }
}
