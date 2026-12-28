import SwiftUI

enum AppColors {
    /// Warm terracotta accent (replaces the default indigo).
    static let accent = Color(red: 0.70, green: 0.33, blue: 0.12)
    /// Warm sand card surface instead of the system white/grey.
    /// Adapts to dark mode via the dynamic provider colour.
    static let surface = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.16, green: 0.12, blue: 0.09, alpha: 1)
            : UIColor(red: 0.98, green: 0.94, blue: 0.87, alpha: 1)
    })
    static let success = Color.green
    static let warning = Color.orange
}
