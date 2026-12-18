import Foundation
protocol HabitsRepository {
    func fetchAll() async throws -> [HabitsEntity]
    func save(_ entity: HabitsEntity) async throws
}
