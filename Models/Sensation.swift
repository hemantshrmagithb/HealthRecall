import Foundation

enum Sensation: String, CaseIterable, Codable, Identifiable, Sendable {
    case pain
    case pressure
    case burning
    case tightness
    case discomfort

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }

    var icon: String {
        switch self {
        case .pain: return "exclamationmark.circle"
        case .pressure: return "gauge.with.dots.needle.bottom.50percent"
        case .burning: return "flame"
        case .tightness: return "capsule.portrait"
        case .discomfort: return "info.circle"
        }
    }
}
