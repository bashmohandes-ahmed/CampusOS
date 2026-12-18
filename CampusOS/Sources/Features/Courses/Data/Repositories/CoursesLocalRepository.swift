import Foundation
actor CoursesLocalRepository {
    private var storage: [CoursesEntity] = []
    func fetchAll() -> [CoursesEntity] { storage }
    func save(_ entity: CoursesEntity) { storage.append(entity) }
}
