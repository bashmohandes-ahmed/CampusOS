import Foundation
enum GradesDTOMapper {
    static func makeDTO(from entity: GradesEntity) -> GradesDTO {
        GradesDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
