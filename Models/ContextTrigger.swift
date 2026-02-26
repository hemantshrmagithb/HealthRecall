import SwiftUI

enum ContextTrigger: String, CaseIterable, Codable, Identifiable, Sendable {
    case sleepChange
    case stress
    case food
    case screenExposure
    case activity

    var id: String { rawValue }

    var label: String {
        switch self {
        case .sleepChange: return "Sleep Change"
        case .stress: return "Stress"
        case .food: return "Food"
        case .screenExposure: return "Screen Exposure"
        case .activity: return "Activity"
        }
    }

    var icon: String {
        switch self {
        case .sleepChange: return "moon.zzz.fill"
        case .stress: return "bolt.heart.fill"
        case .food: return "fork.knife"
        case .screenExposure: return "iphone"
        case .activity: return "figure.walk"
        }
    }
}
