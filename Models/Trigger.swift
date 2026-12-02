import SwiftUI

enum Trigger: String, CaseIterable, Codable, Identifiable, Sendable {
    case lateSleep
    case skippedMeal
    case screenTime
    case dehydration
    case overwork
    case weather
    case exercise
    case caffeine

    var id: String { rawValue }

    var label: String {
        switch self {
        case .lateSleep: return "Late Sleep"
        case .skippedMeal: return "Skipped Meal"
        case .screenTime: return "Screen Time"
        case .dehydration: return "Dehydration"
        case .overwork: return "Overwork"
        case .weather: return "Weather"
        case .exercise: return "Exercise"
        case .caffeine: return "Caffeine"
        }
    }

    var icon: String {
        switch self {
        case .lateSleep: return "moon.zzz.fill"
        case .skippedMeal: return "fork.knife"
        case .screenTime: return "iphone"
        case .dehydration: return "drop.fill"
        case .overwork: return "briefcase.fill"
        case .weather: return "cloud.sun.fill"
        case .exercise: return "figure.run"
        case .caffeine: return "cup.and.saucer.fill"
        }
    }

    var color: Color {
        switch self {
        case .lateSleep: return .indigo
        case .skippedMeal: return .orange
        case .screenTime: return .blue
        case .dehydration: return .cyan
        case .overwork: return .red
        case .weather: return .teal
        case .exercise: return .green
        case .caffeine: return .brown
        }
    }
}
