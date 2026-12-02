import SwiftUI

struct DoctorView: View {
    @Environment(AppEnvironment.self) private var appEnv

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppSpacing.lg) {
                    // Header
                    headerSection

                    if appEnv.memories.isEmpty {
                        emptyState
                            .frame(maxHeight: .infinity)
                    } else {
                        // Most Common Issues
                        commonIssuesSection

                        // Frequency Overview
                        frequencySection

                        // Time-of-Day Patterns
                        timeOfDaySection

                        // Recent Entries
                        recentEntriesSection
                    }

                    // Privacy footer
                    privacyFooter
                }
                .frame(maxWidth: .infinity, minHeight: 0)
                .padding(.horizontal, AppSpacing.screenPadding)
                .padding(.bottom, AppSpacing.xl)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Health Recall")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(spacing: AppSpacing.sm) {
            Image(systemName: "heart.text.clipboard")
                .font(.system(size: 36))
                .foregroundStyle(.secondary)

            Text("Health Summary")
                .font(AppTypography.title2)
                .foregroundStyle(.primary)

            Text("A factual overview of your recent health entries.\nDesigned for quick reference.")
                .font(AppTypography.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, AppSpacing.lg)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: AppSpacing.md) {
            Text("No entries yet")
                .font(AppTypography.headline)
                .foregroundStyle(.secondary)

            Text("Add health memory cards to see\nyour summary here.")
                .font(AppTypography.subheadline)
                .foregroundStyle(.tertiary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, AppSpacing.xl)
    }

    // MARK: - Most Common Issues

    private var commonIssuesSection: some View {
        RecallCard(title: "Most Common", icon: "chart.bar.fill") {
            VStack(spacing: AppSpacing.sm) {
                // Top body areas
                let bodyStats = topBodyAreas()
                if !bodyStats.isEmpty {
                    SectionLabel(text: "Body Areas")
                    ForEach(bodyStats, id: \.area) { stat in
                        RecallRow(
                            icon: stat.area.icon,
                            label: stat.area.label,
                            value: "\(stat.count) time\(stat.count == 1 ? "" : "s")",
                            color: stat.area.color
                        )
                    }
                }

                // Top feelings
                let moodStats = topMoods()
                if !moodStats.isEmpty {
                    SectionLabel(text: "Feelings")
                    ForEach(moodStats, id: \.mood) { stat in
                        RecallRow(
                            icon: stat.mood.icon,
                            label: stat.mood.label,
                            value: "\(stat.count) time\(stat.count == 1 ? "" : "s")",
                            color: stat.mood.color
                        )
                    }
                }

                // Top triggers
                let triggerStats = topTriggers()
                if !triggerStats.isEmpty {
                    SectionLabel(text: "Common Triggers")
                    ForEach(triggerStats, id: \.trigger) { stat in
                        RecallRow(
                            icon: stat.trigger.icon,
                            label: stat.trigger.label,
                            value: "\(stat.count)",
                            color: stat.trigger.color
                        )
                    }
                }
            }
        }
    }

    // MARK: - Frequency Overview

    private var frequencySection: some View {
        RecallCard(title: "Frequency", icon: "calendar") {
            VStack(spacing: AppSpacing.lg) {
                frequencyInsight(label: "Last 7 Days", days: 7)
                Divider()
                frequencyInsight(label: "Last 14 Days", days: 14)
                Divider()
                frequencyInsight(label: "Last 28 Days", days: 28)
            }
        }
    }

    private func frequencyInsight(label: String, days: Int) -> some View {
        let entries = memoriesInRange(days: days)
        let count = entries.count

        return VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(AppTypography.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.primary)

            if count == 0 {
                Text("No observations recorded")
                    .font(AppTypography.caption)
                    .foregroundStyle(.tertiary)
            } else {
                Text("\(count) observation\(count == 1 ? "" : "s") recorded")
                    .font(AppTypography.caption)
                    .foregroundStyle(.secondary)

                Text("Typical intensity: \(averageIntensityLabel(for: entries))")
                    .font(AppTypography.caption)
                    .foregroundStyle(.secondary)

                Text("Pattern: \(patternSummary(count: count, days: days))")
                    .font(AppTypography.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func memoriesInRange(days: Int) -> [Memory] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -days, to: Date()) ?? Date()
        return appEnv.memories.filter { $0.date >= cutoff }
    }

    private func averageIntensityLabel(for entries: [Memory]) -> String {
        guard !entries.isEmpty else { return "—" }
        let scores = entries.map { entry -> Int in
            switch entry.intensity {
            case .low: return 1
            case .medium: return 2
            case .high: return 3
            }
        }
        let avg = Double(scores.reduce(0, +)) / Double(scores.count)
        if avg < 1.5 { return "Low" }
        else if avg < 2.5 { return "Medium" }
        else { return "High" }
    }

    private func patternSummary(count: Int, days: Int) -> String {
        let rate = Double(count) / Double(days)
        if rate >= 1.0 { return "Frequent activity" }
        else if rate >= 0.5 { return "Regular activity" }
        else if rate >= 0.15 { return "Moderate activity" }
        else if count > 0 { return "Sparse activity" }
        else { return "No activity" }
    }

    // MARK: - Time of Day

    private var timeOfDaySection: some View {
        RecallCard(title: "Time of Day", icon: "clock.fill") {
            let patterns = timePatterns()
            VStack(spacing: AppSpacing.sm) {
                TimeRow(label: "Morning", period: "6am – 12pm", count: patterns.morning, total: appEnv.memories.count)
                TimeRow(label: "Afternoon", period: "12pm – 5pm", count: patterns.afternoon, total: appEnv.memories.count)
                TimeRow(label: "Evening", period: "5pm – 9pm", count: patterns.evening, total: appEnv.memories.count)
                TimeRow(label: "Night", period: "9pm – 6am", count: patterns.night, total: appEnv.memories.count)
            }
        }
    }

    // MARK: - Recent Entries

    private var recentEntriesSection: some View {
        RecallCard(title: "Recent Entries", icon: "list.bullet") {
            VStack(spacing: AppSpacing.sm) {
                ForEach(appEnv.memories.prefix(5)) { memory in
                    HStack(spacing: AppSpacing.sm) {
                        Image(systemName: memory.mood.icon)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundStyle(memory.mood.color)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(memory.note.isEmpty ? memory.summary : memory.note)
                                .font(AppTypography.caption)
                                .foregroundStyle(.primary)
                                .lineLimit(1)

                            Text(memory.formattedDate)
                                .font(AppTypography.caption2)
                                .foregroundStyle(.tertiary)
                        }

                        Spacer()

                        // Intensity indicator
                        Circle()
                            .fill(memory.intensity.color)
                            .frame(width: 8, height: 8)
                    }
                    .padding(.vertical, 2)

                    if memory.id != appEnv.memories.prefix(5).last?.id {
                        Divider()
                    }
                }
            }
        }
    }

    // MARK: - Privacy Footer

    private var privacyFooter: some View {
        HStack(spacing: AppSpacing.sm) {
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 14))
                .foregroundStyle(.tertiary)

            Text("All data is stored locally on this device. Nothing is shared.")
                .font(AppTypography.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding(.top, AppSpacing.md)
    }

    // MARK: - Data Helpers

    private func topBodyAreas() -> [(area: BodyArea, count: Int)] {
        let grouped = Dictionary(grouping: appEnv.memories, by: { $0.bodyArea })
        return grouped.map { (area: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
            .prefix(4)
            .map { $0 }
    }

    private func topMoods() -> [(mood: MoodType, count: Int)] {
        let grouped = Dictionary(grouping: appEnv.memories, by: { $0.mood })
        return grouped.map { (mood: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
            .prefix(4)
            .map { $0 }
    }

    private func topTriggers() -> [(trigger: Trigger, count: Int)] {
        let allTriggers = appEnv.memories.flatMap { $0.triggers }
        let grouped = Dictionary(grouping: allTriggers, by: { $0 })
        return grouped.map { (trigger: $0.key, count: $0.value.count) }
            .sorted { $0.count > $1.count }
            .prefix(4)
            .map { $0 }
    }

    private func memoriesInDays(_ days: Int) -> Int {
        let cutoff = Calendar.current.date(byAdding: .day, value: -days, to: Date()) ?? Date()
        return appEnv.memories.filter { $0.date >= cutoff }.count
    }

    private func timePatterns() -> (morning: Int, afternoon: Int, evening: Int, night: Int) {
        var morning = 0, afternoon = 0, evening = 0, night = 0
        let calendar = Calendar.current
        for memory in appEnv.memories {
            let hour = calendar.component(.hour, from: memory.date)
            switch hour {
            case 6..<12: morning += 1
            case 12..<17: afternoon += 1
            case 17..<21: evening += 1
            default: night += 1
            }
        }
        return (morning, afternoon, evening, night)
    }
}

// MARK: - Recall Card Container

struct RecallCard<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Label(title, systemImage: icon)
                .font(AppTypography.headline)
                .foregroundStyle(.primary)

            content
        }
        .padding(AppSpacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.systemBackground))
        )
    }
}

// MARK: - Section Label

struct SectionLabel: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.system(size: 11, weight: .semibold, design: .rounded))
            .foregroundStyle(.tertiary)
            .padding(.top, 4)
    }
}

// MARK: - Recall Row

struct RecallRow: View {
    var icon: String?
    let label: String
    let value: String
    let color: Color

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundStyle(color)
                    .frame(width: 24)
            }

            Text(label)
                .font(AppTypography.subheadline)
                .foregroundStyle(.primary)

            Spacer()

            Text(value)
                .font(AppTypography.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Frequency Row

struct FrequencyRow: View {
    let label: String
    let count: Int

    var body: some View {
        HStack {
            Text(label)
                .font(AppTypography.subheadline)
                .foregroundStyle(.primary)

            Spacer()

            Text("\(count) entr\(count == 1 ? "y" : "ies")")
                .font(AppTypography.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Time Row

struct TimeRow: View {
    let label: String
    let period: String
    let count: Int
    let total: Int

    private var fraction: CGFloat {
        total > 0 ? CGFloat(count) / CGFloat(total) : 0
    }

    var body: some View {
        HStack(spacing: AppSpacing.sm) {
            VStack(alignment: .leading, spacing: 1) {
                Text(label)
                    .font(AppTypography.subheadline)
                    .foregroundStyle(.primary)
                Text(period)
                    .font(AppTypography.caption2)
                    .foregroundStyle(.tertiary)
            }
            .frame(width: 100, alignment: .leading)

            // Minimal bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(.systemFill))
                        .frame(height: 6)

                    Capsule()
                        .fill(Color(.secondaryLabel))
                        .frame(width: max(fraction * geo.size.width, fraction > 0 ? 6 : 0), height: 6)
                }
                .frame(maxHeight: .infinity, alignment: .center)
            }
            .frame(height: 24)

            Text("\(count)")
                .font(AppTypography.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
                .frame(width: 30, alignment: .trailing)
        }
    }
}
