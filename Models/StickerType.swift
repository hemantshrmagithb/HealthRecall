import SwiftUI

enum StickerType: String, CaseIterable, Codable, Identifiable, Sendable {
    case heart
    case brain
    case leaf
    case smiley
    case heartbeat

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }

    var icon: String {
        switch self {
        case .heart: return "heart.fill"
        case .brain: return "brain.head.profile"
        case .leaf: return "leaf.fill"
        case .smiley: return "face.smiling.fill"
        case .heartbeat: return "waveform.path.ecg"
        }
    }

    var color: Color {
        switch self {
        case .heart: return .pink
        case .brain: return .purple
        case .leaf: return .green
        case .smiley: return .yellow
        case .heartbeat: return .red
        }
    }
}
