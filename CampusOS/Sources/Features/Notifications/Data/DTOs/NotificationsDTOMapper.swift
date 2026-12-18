import Foundation
enum NotificationsDTOMapper {
    static func makeDTO(from entity: NotificationsEntity) -> NotificationsDTO {
        NotificationsDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
