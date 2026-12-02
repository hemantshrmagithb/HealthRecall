import SwiftUI

enum OnboardingColors {
    static let slideColors: [Color] = [
        Color(hue: 0.55, saturation: 0.50, brightness: 0.85),  // Calm Blue
        Color(hue: 0.78, saturation: 0.40, brightness: 0.80),  // Soft Purple
        Color(hue: 0.08, saturation: 0.60, brightness: 0.95),  // Warm Orange
        Color(hue: 0.40, saturation: 0.45, brightness: 0.80)   // Serene Teal
    ]

    static let slideBackgrounds: [LinearGradient] = slideColors.map { color in
        LinearGradient(
            colors: [color.opacity(0.15), color.opacity(0.05)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static func background(for index: Int) -> LinearGradient {
        guard index >= 0 && index < slideBackgrounds.count else {
            return slideBackgrounds[0]
        }
        return slideBackgrounds[index]
    }
}
