import Foundation
actor NotesLocalRepository {
    private var storage: [NotesEntity] = []
    func fetchAll() -> [NotesEntity] { storage }
    func save(_ entity: NotesEntity) { storage.append(entity) }
}
