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

    var icon: String {
        switch self {
        case .calm: return "leaf"
        case .anxious: return "waveform.path.ecg"
        case .overwhelmed: return "multiply.circle"
        case .neutral: return "face.dashed"
        }
    }
}
