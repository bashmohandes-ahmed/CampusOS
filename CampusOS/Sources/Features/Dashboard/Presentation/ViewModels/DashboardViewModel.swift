import Foundation
import Combine
@MainActor
final class DashboardViewModel: ObservableObject {
    @Published private(set) var items: [String] = []
    func add(_ item: String) {
        let value = item.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !value.isEmpty else { return }
        items.append(value)
    }
}
