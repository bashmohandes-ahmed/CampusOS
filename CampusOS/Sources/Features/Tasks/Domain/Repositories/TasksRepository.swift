import Foundation
protocol TasksRepository {
    func fetchAll() async throws -> [TasksEntity]
    func save(_ entity: TasksEntity) async throws
}
