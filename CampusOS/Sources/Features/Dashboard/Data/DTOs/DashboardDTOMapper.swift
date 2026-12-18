import Foundation
enum DashboardDTOMapper {
    static func makeDTO(from entity: DashboardEntity) -> DashboardDTO {
        DashboardDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
