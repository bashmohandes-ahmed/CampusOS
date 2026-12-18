import Foundation
enum SettingsDTOMapper {
    static func makeDTO(from entity: SettingsEntity) -> SettingsDTO {
        SettingsDTO(title: entity.title, timestamp: entity.createdAt)
    }
}
