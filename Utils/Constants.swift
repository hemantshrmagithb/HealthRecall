import Foundation

enum Constants {
    static let appName = "HealthMemory"
    static let appVersion = "1.0"

    // XP
    static let xpPerMemory = 25
    static let xpBonusStreak = 10
    static let xpBonusAllTags = 15

    // Streak
    static let maxStreakDisplay = 365

    // Onboarding
    static let onboardingSlideCount = 4

    // Storage Keys
    static let memoriesKey = "stored_memories"
    static let userStatsKey = "stored_user_stats"
    static let achievementsKey = "stored_achievements"
    static let onboardingCompleteKey = "has_completed_onboarding"
    static let lastEntryDateKey = "last_entry_date"
}
