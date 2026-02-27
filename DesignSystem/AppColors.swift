import SwiftUI

enum AppColors {
    // MARK: - Primary Palette
    static let primary = Color(hue: 0.0, saturation: 0.60, brightness: 0.78)
    static let secondary = Color(hue: 0.97, saturation: 0.40, brightness: 0.72)
    static let accent = Color(hue: 0.02, saturation: 0.50, brightness: 0.82)

    // MARK: - Backgrounds
    static let backgroundPrimary = Color(.systemBackground)
    static let backgroundSecondary = Color(.secondarySystemBackground)
    static let backgroundTertiary = Color(.tertiarySystemBackground)

    // MARK: - Text
    static let textPrimary = Color(.label)
    static let textSecondary = Color(.secondaryLabel)
    static let textTertiary = Color(.tertiaryLabel)

    // MARK: - Semantic
    static let success = Color.green
    static let warning = Color.orange
    static let error = Color.red

    // MARK: - Gradients
    static let primaryGradient = LinearGradient(
        colors: [primary, secondary],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let calmGradient = LinearGradient(
        colors: [
            Color(hue: 0.55, saturation: 0.25, brightness: 0.95),
            Color(hue: 0.62, saturation: 0.20, brightness: 0.98)
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static let warmGradient = LinearGradient(
        colors: [
            Color(hue: 0.08, saturation: 0.35, brightness: 0.98),
            Color(hue: 0.12, saturation: 0.25, brightness: 1.0)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: - Card
    static let cardBackground = Color(.secondarySystemBackground)
    static let cardBorder = Color(.separator)

    // MARK: - Dynamic Adaptive Colors
    /// Pure black in dark mode, standard system background in light mode
    static var dynamicBackground: Color {
        Color(UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? .black : .systemBackground
        })
    }

    /// Pure black in dark mode, system grouped background in light mode
    static var dynamicGroupedBackground: Color {
        Color(UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? .black : .systemGroupedBackground
        })
    }

    /// Accent color (primary) in dark mode, black (label) in light mode (for selection states)
    static var adaptiveSelectionBackground: Color {
        Color(UIColor { traitCollection in
            if traitCollection.userInterfaceStyle == .dark {
                return UIColor(AppColors.primary)
            } else {
                return .label
            }
        })
    }
}
