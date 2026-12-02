import Foundation

struct Achievement: Identifiable, Codable, Sendable {
    var id: UUID
    var title: String
    var description: String
    var isUnlocked: Bool
    var icon: String

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        isUnlocked: Bool = false,
        icon: String = "star.fill"
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.isUnlocked = isUnlocked
        self.icon = icon
    }

    static let defaultAchievements: [Achievement] = [
        Achievement(
            title: "First Entry",
            description: "Create your first health memory",
            icon: "pencil.circle.fill"
        ),
        Achievement(
            title: "Streak Starter",
            description: "Log memories 3 days in a row",
            icon: "flame.fill"
        ),
        Achievement(
            title: "Mood Explorer",
            description: "Use all mood types at least once",
            icon: "face.smiling.fill"
        ),
        Achievement(
            title: "Health Tracker",
            description: "Use all health tags at least once",
            icon: "heart.text.square.fill"
        ),
        Achievement(
            title: "Weekly Warrior",
            description: "Maintain a 7-day streak",
            icon: "calendar.badge.checkmark"
        ),
        Achievement(
            title: "XP Collector",
            description: "Earn 500 XP total",
            icon: "star.circle.fill"
        )
    ]
}
