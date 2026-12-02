import SwiftUI

enum MoodType: String, CaseIterable, Codable, Identifiable, Sendable {
    case happy
    case calm
    case neutral
    case stressed
    case sad
    case energetic

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .calm: return "😌"
        case .neutral: return "😐"
        case .stressed: return "😰"
        case .sad: return "😢"
        case .energetic: return "⚡"
        }
    }

    var icon: String {
        switch self {
        case .happy: return "heart.fill"
        case .calm: return "leaf.fill"
        case .neutral: return "circle.fill"
        case .stressed: return "waveform.path.ecg"
        case .sad: return "cloud.rain.fill"
        case .energetic: return "bolt.heart.fill"
        }
    }

    var label: String {
        rawValue.capitalized
    }

    var color: Color {
        switch self {
        case .happy: return Color(hue: 0.13, saturation: 0.7, brightness: 0.95)
        case .calm: return Color(hue: 0.55, saturation: 0.4, brightness: 0.85)
        case .neutral: return Color(hue: 0.0, saturation: 0.0, brightness: 0.75)
        case .stressed: return Color(hue: 0.05, saturation: 0.6, brightness: 0.9)
        case .sad: return Color(hue: 0.62, saturation: 0.5, brightness: 0.7)
        case .energetic: return Color(hue: 0.08, saturation: 0.8, brightness: 1.0)
        }
    }

    var gradient: LinearGradient {
        LinearGradient(
            colors: [color.opacity(0.6), color.opacity(0.2)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
