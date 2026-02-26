import Foundation

enum SleepFeeling: String, CaseIterable, Codable, Identifiable, Sendable {
    case rested
    case disturbed
    case poor

    var id: String { rawValue }

    var label: String {
        rawValue.capitalized
    }
}
