import SwiftUI

enum MemoryEnvironment: String, CaseIterable, Codable, Identifiable, Sendable {
    case home
    case college
    case work
    case travel

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }

    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .college: return "graduationcap.fill"
        case .work: return "building.2.fill"
        case .travel: return "car.fill"
        }
    }

    var color: Color {
        switch self {
        case .home: return Color(hue: 0.58, saturation: 0.40, brightness: 0.78)
        case .college: return Color(hue: 0.75, saturation: 0.35, brightness: 0.75)
        case .work: return Color(hue: 0.10, saturation: 0.40, brightness: 0.80)
        case .travel: return Color(hue: 0.55, saturation: 0.45, brightness: 0.80)
        }
    }
}
