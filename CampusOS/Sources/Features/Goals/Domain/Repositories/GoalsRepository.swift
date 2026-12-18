import Foundation
protocol GoalsRepository {
    func fetchAll() async throws -> [GoalsEntity]
    func save(_ entity: GoalsEntity) async throws
}
