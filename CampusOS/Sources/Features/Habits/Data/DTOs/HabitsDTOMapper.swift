import Foundation
enum HabitsDTOMapper {
    static func makeDTO(from entity: HabitsEntity) -> HabitsDTO {
        HabitsDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
