import Foundation
enum ScheduleDTOMapper {
    static func makeDTO(from entity: ScheduleEntity) -> ScheduleDTO {
        ScheduleDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
