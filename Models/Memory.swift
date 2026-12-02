import Foundation

struct Memory: Identifiable, Codable, Sendable {
    var id: UUID
    var date: Date
    var mood: MoodType
    var intensity: Intensity
    var bodyArea: BodyArea
    var triggers: [Trigger]
    var note: String
    var healthTags: [HealthTag]
    var sticker: StickerType
    var xpEarned: Int
    
    // Expanded fields
    var confidence: Double // 0.0 (Not Sure) to 1.0 (Very Clear)
    var beforeFeeling: MoodType?
    var afterFeeling: MoodType?
    var energyImpact: EnergyImpact?
    var environment: MemoryEnvironment?

    init(
        id: UUID = UUID(),
        date: Date = Date(),
        mood: MoodType,
        intensity: Intensity = .medium,
        bodyArea: BodyArea = .fullBody,
        triggers: [Trigger] = [],
        note: String = "",
        healthTags: [HealthTag] = [],
        sticker: StickerType = .heart,
        xpEarned: Int = 0,
        confidence: Double = 0.8,
        beforeFeeling: MoodType? = nil,
        afterFeeling: MoodType? = nil,
        energyImpact: EnergyImpact? = nil,
        environment: MemoryEnvironment? = nil
    ) {
        self.id = id
        self.date = date
        self.mood = mood
        self.intensity = intensity
        self.bodyArea = bodyArea
        self.triggers = triggers
        self.note = String(note.prefix(60))
        self.healthTags = healthTags
        self.sticker = sticker
        self.xpEarned = xpEarned
        self.confidence = confidence
        self.beforeFeeling = beforeFeeling
        self.afterFeeling = afterFeeling
        self.energyImpact = energyImpact
        self.environment = environment
    }

    /// Auto-generated summary from structured fields
    var summary: String {
        var parts: [String] = []
        parts.append(mood.label)
        parts.append(intensity.label)

        if bodyArea != .fullBody {
            parts.append("· \(bodyArea.label)")
        }

        if !triggers.isEmpty {
            let triggerText = triggers.prefix(2).map { $0.label }.joined(separator: ", ")
            parts.append("· \(triggerText)")
        }

        return parts.joined(separator: " ")
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    var relativeDate: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }

    static let sampleMemories: [Memory] = [
        Memory(
            mood: .stressed,
            intensity: .medium,
            bodyArea: .head,
            triggers: [.lateSleep, .screenTime],
            note: "Mild headache after late sleep",
            healthTags: [.sleep, .stress],
            sticker: .brain,
            xpEarned: 25
        ),
        Memory(
            mood: .sad,
            intensity: .low,
            bodyArea: .fullBody,
            triggers: [.overwork],
            note: "Felt unusually tired today",
            healthTags: [.energy],
            sticker: .leaf,
            xpEarned: 30
        ),
        Memory(
            mood: .calm,
            intensity: .low,
            bodyArea: .chest,
            triggers: [.exercise],
            note: "Good breathing after yoga",
            healthTags: [.wellness, .focus],
            sticker: .heart,
            xpEarned: 25
        ),
        Memory(
            mood: .stressed,
            intensity: .high,
            bodyArea: .stomach,
            triggers: [.skippedMeal, .caffeine],
            note: "Stomach discomfort in evening",
            healthTags: [.stress],
            sticker: .heartbeat,
            xpEarned: 35
        )
    ]
}
