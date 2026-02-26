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
}
