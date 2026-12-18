import Foundation
enum AnalyticsDTOMapper {
    static func makeDTO(from entity: AnalyticsEntity) -> AnalyticsDTO {
        AnalyticsDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
