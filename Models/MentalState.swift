import Foundation

enum MentalState: String, CaseIterable, Codable, Identifiable, Sendable {
    case calm
    case anxious
    case overwhelmed
    case neutral

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }
}
