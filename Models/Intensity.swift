import SwiftUI

struct Intensity: RawRepresentable, Codable, Identifiable, Sendable, Equatable {
    var value: Double // 0.0 (Low) to 1.0 (High)
    
    init(_ value: Double) {
        self.value = max(0, min(1, value))
    }
    
    init?(rawValue: String) {
        switch rawValue.lowercased() {
        case "low": self.value = 0.2
        case "medium": self.value = 0.5
        case "high": self.value = 0.8
        default: self.value = 0.5
        }
    }
    
    var rawValue: String {
        label.lowercased()
    }
    
    var id: Double { value }

    var label: String {
        if value < 0.33 { return "Low" }
        if value < 0.66 { return "Medium" }
        return "High"
    }

    var icon: String {
        if value < 0.33 { return "circle.fill" }
        if value < 0.66 { return "circle.inset.filled" }
        return "exclamationmark.circle.fill"
    }

    var color: Color {
        // Blending from a calm teal/blue to the primary red based on intensity
        let primaryRed = Color(hue: 0.0, saturation: 0.60, brightness: 0.78)
        let neutralGray = Color(.systemGray3)
        return value > 0.5 ? primaryRed : neutralGray
    }

    static let low = Intensity(0.2)
    static let medium = Intensity(0.5)
    static let high = Intensity(0.8)
    
    static var allCases: [Intensity] { [.low, .medium, .high] }
}
