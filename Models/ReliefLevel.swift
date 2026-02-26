import Foundation

enum ReliefLevel: String, CaseIterable, Codable, Identifiable, Sendable {
    case none
    case partial
    case good

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }
}
