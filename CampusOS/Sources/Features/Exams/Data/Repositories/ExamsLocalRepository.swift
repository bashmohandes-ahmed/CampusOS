import Foundation
actor ExamsLocalRepository {
    private var storage: [ExamsEntity] = []
    func fetchAll() -> [ExamsEntity] { storage }
    func save(_ entity: ExamsEntity) { storage.append(entity) }
}
