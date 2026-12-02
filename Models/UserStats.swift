import Foundation

struct UserStats: Codable, Sendable {
    var totalXP: Int
    var level: Int
    var currentStreak: Int
    var longestStreak: Int

    init(
        totalXP: Int = 0,
        level: Int = 1,
        currentStreak: Int = 0,
        longestStreak: Int = 0
    ) {
        self.totalXP = totalXP
        self.level = level
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
    }

    var xpForNextLevel: Int {
        level * 100
    }

    var xpProgress: Double {
        let xpInCurrentLevel = totalXP - xpRequiredForLevel(level)
        let xpNeeded = xpForNextLevel
        guard xpNeeded > 0 else { return 0 }
        return min(Double(xpInCurrentLevel) / Double(xpNeeded), 1.0)
    }

    var levelTitle: String {
        switch level {
        case 1: return "Beginner"
        case 2...4: return "Explorer"
        case 5...9: return "Mindful"
        case 10...14: return "Balanced"
        case 15...19: return "Wellness Pro"
        default: return "Health Champion"
        }
    }

    private func xpRequiredForLevel(_ level: Int) -> Int {
        guard level > 1 else { return 0 }
        var total = 0
        for l in 1..<level {
            total += l * 100
        }
        return total
    }

    mutating func addXP(_ amount: Int) {
        totalXP += amount
        while totalXP >= xpRequiredForLevel(level + 1) {
            level += 1
        }
    }

    mutating func recordStreak() {
        currentStreak += 1
        if currentStreak > longestStreak {
            longestStreak = currentStreak
        }
    }

    mutating func resetStreak() {
        currentStreak = 0
    }
}
