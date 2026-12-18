import Foundation
enum ExamsDTOMapper {
    static func makeDTO(from entity: ExamsEntity) -> ExamsDTO {
        ExamsDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
