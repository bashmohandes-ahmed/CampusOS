import Foundation
enum CoursesDTOMapper {
    static func makeDTO(from entity: CoursesEntity) -> CoursesDTO {
        CoursesDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
