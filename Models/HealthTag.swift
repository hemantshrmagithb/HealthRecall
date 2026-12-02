import SwiftUI

enum HealthTag: String, CaseIterable, Codable, Identifiable, Sendable {
    case sleep
    case stress
    case energy
    case happiness
    case focus
    case wellness

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }

    var icon: String {
        switch self {
        case .sleep: return "moon.zzz.fill"
        case .stress: return "bolt.heart.fill"
        case .energy: return "flame.fill"
        case .happiness: return "face.smiling.fill"
        case .focus: return "eye.fill"
        case .wellness: return "leaf.fill"
        }
    }

    var color: Color {
        switch self {
        case .sleep: return .indigo
        case .stress: return .red
        case .energy: return .orange
        case .happiness: return .yellow
        case .focus: return .blue
        case .wellness: return .green
        }
    }
}
