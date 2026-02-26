import SwiftUI

enum Intensity: String, CaseIterable, Codable, Identifiable, Sendable {
    case low
    case medium
    case high

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }

    var icon: String {
        switch self {
        case .low: return "circle.fill"
        case .medium: return "circle.inset.filled"
        case .high: return "exclamationmark.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .low: return Color(hue: 0.35, saturation: 0.45, brightness: 0.80)
        case .medium: return Color(hue: 0.12, saturation: 0.55, brightness: 0.90)
        case .high: return Color(hue: 0.02, saturation: 0.60, brightness: 0.85)
        }
    }

    var accessibilityLabel: String {
        switch self {
        case .low: return "Low intensity"
        case .medium: return "Medium intensity"
        case .high: return "High intensity"
        }
    }
}
