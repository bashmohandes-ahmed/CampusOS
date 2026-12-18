import Foundation
protocol NotesRepository {
    func fetchAll() async throws -> [NotesEntity]
    func save(_ entity: NotesEntity) async throws
}
