import Foundation
enum TasksDTOMapper {
    static func makeDTO(from entity: TasksEntity) -> TasksDTO {
        TasksDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
