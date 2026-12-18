import Foundation
protocol CoursesRepository {
    func fetchAll() async throws -> [CoursesEntity]
    func save(_ entity: CoursesEntity) async throws
}
