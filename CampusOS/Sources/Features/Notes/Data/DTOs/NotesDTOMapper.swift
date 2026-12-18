import Foundation
enum NotesDTOMapper {
    static func makeDTO(from entity: NotesEntity) -> NotesDTO {
        NotesDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
