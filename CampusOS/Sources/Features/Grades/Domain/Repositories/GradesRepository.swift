import Foundation
protocol GradesRepository {
    func fetchAll() async throws -> [GradesEntity]
    func save(_ entity: GradesEntity) async throws
}
