import Foundation
protocol NotificationsRepository {
    func fetchAll() async throws -> [NotificationsEntity]
    func save(_ entity: NotificationsEntity) async throws
}
