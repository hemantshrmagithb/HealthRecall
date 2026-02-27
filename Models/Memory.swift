import Foundation

struct Memory: Identifiable, Codable, Sendable {
    var id: UUID
    var date: Date

    // 1. Symptom
    var bodyArea: BodyArea
    var sensation: Sensation
    var intensity: Intensity

    // 2. Energy
    var energyLevel: Int          // 1–5
    var energyNote: String

    // 3. Sleep
    var sleepFeeling: SleepFeeling
    var sleepHours: Double

    // 4. Medication
    var tookMedicine: Bool
    var reliefLevel: ReliefLevel
    var sideEffect: String

    // 5. Triggers
    var contextTriggers: [ContextTrigger]

    // 6. Mental State
    var mentalState: MentalState

    // 7. Observation
    var observation: String

    init(
        id: UUID = UUID(),
        date: Date = Date(),
        bodyArea: BodyArea = .fullBody,
        sensation: Sensation = .discomfort,
        intensity: Intensity = .medium,
        energyLevel: Int = 3,
        energyNote: String = "",
        sleepFeeling: SleepFeeling = .rested,
        sleepHours: Double = 7.0,
        tookMedicine: Bool = false,
        reliefLevel: ReliefLevel = .none,
        sideEffect: String = "",
        contextTriggers: [ContextTrigger] = [],
        mentalState: MentalState = .neutral,
        observation: String = ""
    ) {
        self.id = id
        self.date = date
        self.bodyArea = bodyArea
        self.sensation = sensation
        self.intensity = intensity
        self.energyLevel = energyLevel
        self.energyNote = String(energyNote.prefix(60))
        self.sleepFeeling = sleepFeeling
        self.sleepHours = sleepHours
        self.tookMedicine = tookMedicine
        self.reliefLevel = reliefLevel
        self.sideEffect = String(sideEffect.prefix(60))
        self.contextTriggers = contextTriggers
        self.mentalState = mentalState
        self.observation = String(observation.prefix(60))
    }

    /// Short summary for the Home list row
    var summary: String {
        var parts: [String] = []

        // Lead with symptom info
        parts.append("\(sensation.label) in \(bodyArea.label)")

        // Add energy note if notable
        if energyLevel <= 2 {
            parts.append("Low energy")
        }

        // Add sleep if notable
        if sleepFeeling != .rested {
            parts.append("Sleep: \(sleepFeeling.label)")
        }

        // Add mental state if notable
        if mentalState != .neutral {
            parts.append(mentalState.label)
        }

        return parts.prefix(2).joined(separator: " · ")
    }

    /// Title derived from the primary symptom
    var title: String {
        "\(bodyArea.label) — \(sensation.label)"
    }

    var formattedDate: String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: date)
    }

    var relativeDate: String {
        let now = Date()
        let calendar = Calendar.current
        let diff = Int(now.timeIntervalSince(date))
        
        // Under 60 seconds -> "Just now"
        if diff < 60 {
            return "Just now"
        }
        
        // Under 1 hour -> "X min(s) ago"
        let minutes = diff / 60
        if minutes < 60 {
            return minutes == 1 ? "1 min ago" : "\(minutes) mins ago"
        }
        
        // If today -> "X hour(s) ago"
        if calendar.isDateInToday(date) {
            let hours = minutes / 60
            return hours == 1 ? "1 hour ago" : "\(hours) hours ago"
        }
        
        // If yesterday -> "Yesterday"
        if calendar.isDateInYesterday(date) {
            return "Yesterday"
        }
        
        // Otherwise -> "X days ago"
        let startOfToday = calendar.startOfDay(for: now)
        let startOfDate = calendar.startOfDay(for: date)
        let dayDiff = calendar.dateComponents([.day], from: startOfDate, to: startOfToday).day ?? 0
        
        return dayDiff == 1 ? "Yesterday" : "\(dayDiff) days ago"
    }
}
