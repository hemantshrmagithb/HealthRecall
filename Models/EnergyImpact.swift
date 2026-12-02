import SwiftUI

enum EnergyImpact: String, CaseIterable, Codable, Identifiable, Sendable {
    case drained
    case noChange
    case improved

    var id: String { rawValue }

    var label: String {
        switch self {
        case .drained: return "Drained"
        case .noChange: return "No Change"
        case .improved: return "Improved"
        }
    }

    var icon: String {
        switch self {
        case .drained: return "battery.25percent"
        case .noChange: return "battery.50percent"
        case .improved: return "battery.100percent"
        }
    }

    var color: Color {
        switch self {
        case .drained: return Color(hue: 0.02, saturation: 0.50, brightness: 0.80)
        case .noChange: return Color(hue: 0.10, saturation: 0.30, brightness: 0.75)
        case .improved: return Color(hue: 0.38, saturation: 0.45, brightness: 0.75)
        }
    }
}
