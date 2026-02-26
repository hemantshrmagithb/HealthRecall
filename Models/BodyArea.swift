import SwiftUI

enum BodyArea: String, CaseIterable, Codable, Identifiable, Sendable {
    case head
    case chest
    case stomach
    case back
    case legs
    case fullBody

    var id: String { rawValue }

    var label: String {
        switch self {
        case .head: return "Head"
        case .chest: return "Chest"
        case .stomach: return "Stomach"
        case .back: return "Back"
        case .legs: return "Legs"
        case .fullBody: return "Full Body"
        }
    }

    var icon: String {
        switch self {
        case .head: return "brain.head.profile"
        case .chest: return "lungs.fill"
        case .stomach: return "pill.circle.fill"
        case .back: return "figure.stand"
        case .legs: return "figure.walk"
        case .fullBody: return "figure.arms.open"
        }
    }

    var color: Color {
        switch self {
        case .head: return Color(hue: 0.75, saturation: 0.40, brightness: 0.80)
        case .chest: return Color(hue: 0.55, saturation: 0.45, brightness: 0.80)
        case .stomach: return Color(hue: 0.10, saturation: 0.50, brightness: 0.85)
        case .back: return Color(hue: 0.60, saturation: 0.35, brightness: 0.75)
        case .legs: return Color(hue: 0.40, saturation: 0.40, brightness: 0.78)
        case .fullBody: return Color(hue: 0.58, saturation: 0.50, brightness: 0.82)
        }
    }
}
