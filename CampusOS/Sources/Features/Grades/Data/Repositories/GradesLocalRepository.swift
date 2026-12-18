import Foundation
actor GradesLocalRepository {
    private var storage: [GradesEntity] = []
    func fetchAll() -> [GradesEntity] { storage }
    func save(_ entity: GradesEntity) { storage.append(entity) }
}
