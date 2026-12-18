import Foundation
enum GoalsDTOMapper {
    static func makeDTO(from entity: GoalsEntity) -> GoalsDTO {
        GoalsDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
