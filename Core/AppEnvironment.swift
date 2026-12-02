import SwiftUI

@Observable
final class AppEnvironment: @unchecked Sendable {
    var memories: [Memory] = []
    var userStats: UserStats = UserStats()
    var achievements: [Achievement] = Achievement.defaultAchievements
    var hasCompletedOnboarding: Bool = false

    // MARK: - Patient Profile (single source of truth)
    var patientName: String = ""
    var patientDateOfBirth: String = ""
    var patientGender: String = ""
    var patientBloodType: String = ""
    var patientEmail: String = ""
    var patientPhone: String = ""
    var patientAddress: String = ""

    private let defaults = UserDefaults.standard
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init() {
        loadAll()
    }

    // MARK: - Patient Profile Persistence

    func saveProfile() {
        defaults.set(patientName, forKey: "patient_fullName")
        defaults.set(patientDateOfBirth, forKey: "patient_dateOfBirth")
        defaults.set(patientGender, forKey: "patient_gender")
        defaults.set(patientBloodType, forKey: "patient_bloodType")
        defaults.set(patientEmail, forKey: "patient_email")
        defaults.set(patientPhone, forKey: "patient_phone")
        defaults.set(patientAddress, forKey: "patient_address")
    }

    private func loadProfile() {
        patientName = defaults.string(forKey: "patient_fullName") ?? ""
        patientDateOfBirth = defaults.string(forKey: "patient_dateOfBirth") ?? ""
        patientGender = defaults.string(forKey: "patient_gender") ?? ""
        patientBloodType = defaults.string(forKey: "patient_bloodType") ?? ""
        patientEmail = defaults.string(forKey: "patient_email") ?? ""
        patientPhone = defaults.string(forKey: "patient_phone") ?? ""
        patientAddress = defaults.string(forKey: "patient_address") ?? ""
    }

    // MARK: - Memory Management

    func addMemory(_ memory: Memory) {
        var newMemory = memory
        newMemory.xpEarned = Constants.xpPerMemory

        // Bonus XP for streak
        if userStats.currentStreak > 0 {
            newMemory.xpEarned += Constants.xpBonusStreak
        }

        memories.insert(newMemory, at: 0)
        userStats.addXP(newMemory.xpEarned)
        updateStreak()
        checkAchievements()
        saveAll()
    }

    func deleteMemory(_ memory: Memory) {
        memories.removeAll { $0.id == memory.id }
        saveAll()
    }

    // MARK: - Streak

    private func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let lastDateData = defaults.data(forKey: Constants.lastEntryDateKey),
           let lastDate = try? decoder.decode(Date.self, from: lastDateData) {
            let lastDay = calendar.startOfDay(for: lastDate)
            let daysBetween = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

            if daysBetween == 1 {
                userStats.recordStreak()
            } else if daysBetween > 1 {
                userStats.resetStreak()
                userStats.recordStreak()
            }
            // Same day — no change to streak
        } else {
            userStats.recordStreak()
        }

        if let dateData = try? encoder.encode(Date()) {
            defaults.set(dateData, forKey: Constants.lastEntryDateKey)
        }
    }

    // MARK: - Achievements

    private func checkAchievements() {
        // First Entry
        if memories.count >= 1 {
            unlockAchievement(titled: "First Entry")
        }

        // Streak Starter
        if userStats.currentStreak >= 3 {
            unlockAchievement(titled: "Streak Starter")
        }

        // Weekly Warrior
        if userStats.currentStreak >= 7 {
            unlockAchievement(titled: "Weekly Warrior")
        }

        // Mood Explorer
        let usedMoods = Set(memories.map { $0.mood })
        if usedMoods.count == MoodType.allCases.count {
            unlockAchievement(titled: "Mood Explorer")
        }

        // Health Tracker
        let usedTags = Set(memories.flatMap { $0.healthTags })
        if usedTags.count == HealthTag.allCases.count {
            unlockAchievement(titled: "Health Tracker")
        }

        // XP Collector
        if userStats.totalXP >= 500 {
            unlockAchievement(titled: "XP Collector")
        }
    }

    private func unlockAchievement(titled title: String) {
        if let index = achievements.firstIndex(where: { $0.title == title && !$0.isUnlocked }) {
            achievements[index].isUnlocked = true
        }
    }

    // MARK: - Onboarding

    func completeOnboarding() {
        hasCompletedOnboarding = true
        defaults.set(true, forKey: Constants.onboardingCompleteKey)
    }

    // MARK: - Mood Insights

    var dominantMood: MoodType? {
        guard !memories.isEmpty else { return nil }
        let moodCounts = Dictionary(grouping: memories, by: { $0.mood })
        return moodCounts.max(by: { $0.value.count < $1.value.count })?.key
    }

    var recentMoods: [MoodType] {
        Array(memories.prefix(7).map { $0.mood })
    }

    var recentBodyAreas: [BodyArea] {
        Array(memories.prefix(10).map { $0.bodyArea })
    }

    // MARK: - Persistence

    private func saveAll() {
        if let memoriesData = try? encoder.encode(memories) {
            defaults.set(memoriesData, forKey: Constants.memoriesKey)
        }
        if let statsData = try? encoder.encode(userStats) {
            defaults.set(statsData, forKey: Constants.userStatsKey)
        }
        if let achievementsData = try? encoder.encode(achievements) {
            defaults.set(achievementsData, forKey: Constants.achievementsKey)
        }
    }

    private func loadAll() {
        hasCompletedOnboarding = defaults.bool(forKey: Constants.onboardingCompleteKey)

        if let memoriesData = defaults.data(forKey: Constants.memoriesKey),
           let decoded = try? decoder.decode([Memory].self, from: memoriesData) {
            memories = decoded
        }

        if let statsData = defaults.data(forKey: Constants.userStatsKey),
           let decoded = try? decoder.decode(UserStats.self, from: statsData) {
            userStats = decoded
        }

        if let achievementsData = defaults.data(forKey: Constants.achievementsKey),
           let decoded = try? decoder.decode([Achievement].self, from: achievementsData) {
            achievements = decoded
        }

        loadProfile()
    }
}
