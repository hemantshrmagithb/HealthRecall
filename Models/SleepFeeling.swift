import Foundation

enum SleepFeeling: String, CaseIterable, Codable, Identifiable, Sendable {
    case rested
    case disturbed
    case poor

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }

    var icon: String {
        switch self {
        case .rested: return "sun.max"
        case .disturbed: return "cloud.sun"
        case .poor: return "cloud.bolt"
        }
    }
}
