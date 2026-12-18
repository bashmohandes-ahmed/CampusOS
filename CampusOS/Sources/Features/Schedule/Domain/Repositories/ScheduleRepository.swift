import Foundation
protocol ScheduleRepository {
    func fetchAll() async throws -> [ScheduleEntity]
    func save(_ entity: ScheduleEntity) async throws
}
