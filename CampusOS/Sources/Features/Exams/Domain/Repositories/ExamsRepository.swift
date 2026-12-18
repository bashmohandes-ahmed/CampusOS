import Foundation
protocol ExamsRepository {
    func fetchAll() async throws -> [ExamsEntity]
    func save(_ entity: ExamsEntity) async throws
}
