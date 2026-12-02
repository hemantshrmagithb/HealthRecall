import SwiftUI

struct WeeklyReflectionView: View {
    @Environment(AppEnvironment.self) private var appEnv

    private var weekMemories: [Memory] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return appEnv.memories.filter { $0.date >= cutoff }
    }

    var body: some View {
        GeometryReader { geometry in
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: AppSpacing.xl) {
                    // Header
                    headerSection

                    if weekMemories.isEmpty {
                        emptyState
                    } else {
                        // Reflections
                        reflectionCards

                        // Week at a glance
                        weekGlanceSection

                        // Closing
                        closingMessage
                    }
                    
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, AppSpacing.screenPadding)
                .padding(.top, AppSpacing.lg)
                .padding(.bottom, AppSpacing.xl + 16) // Extra clearance above tab bar
                .frame(minHeight: geometry.size.height) // Ensures full-screen stretch
            }
        }
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.07, green: 0.07, blue: 0.09),
                    Color(red: 0.10, green: 0.10, blue: 0.14)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(spacing: AppSpacing.md) {
            Image(systemName: "leaf.fill")
                .font(.system(size: 36))
                .foregroundStyle(
                    Color(hue: 0.38, saturation: 0.30, brightness: 0.60)
                )
                .padding(.top, AppSpacing.md)

            Text("Weekly Reflection")
                .font(AppTypography.title2)
                .foregroundStyle(AppColors.textPrimary)

            Text(dateRangeString)
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            Text("\(weekMemories.count) health \(weekMemories.count == 1 ? "memory" : "memories") this week")
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppSpacing.lg)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: AppSpacing.lg) {
            Spacer(minLength: 0)

            Image(systemName: "moon.stars.fill")
                .font(.system(size: 44))
                .foregroundStyle(AppColors.textTertiary.opacity(0.5))

            Text("No entries this week")
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.textSecondary)

            Text("Add some health memory cards\nto see your weekly reflection.")
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.textTertiary)
                .multilineTextAlignment(.center)

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Reflection Cards

    private var reflectionCards: some View {
        VStack(spacing: AppSpacing.md) {
            ForEach(generateReflections(), id: \.self) { reflection in
                ReflectionBubble(text: reflection)
            }
        }
    }

    // MARK: - Week at a Glance

    private var weekGlanceSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("This week at a glance")
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.textPrimary)

            // Mood strip
            HStack(spacing: AppSpacing.sm) {
                ForEach(weekMemories.prefix(7)) { memory in
                    VStack(spacing: 4) {
                        Text(memory.mood.emoji)
                            .font(.system(size: 22))

                        Text(shortDay(memory.date))
                            .font(.system(size: 10, weight: .medium, design: .rounded))
                            .foregroundStyle(AppColors.textTertiary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(AppColors.backgroundSecondary)
            )
        }
    }

    // MARK: - Closing Message

    private var closingMessage: some View {
        VStack(spacing: AppSpacing.sm) {
            Text("Remember")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            Text("These reflections are simply observations,\nnot medical advice. Be kind to yourself. 💛")
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(.top, AppSpacing.md)
    }

    // MARK: - Reflection Generation

    private func generateReflections() -> [String] {
        var reflections: [String] = []
        guard !weekMemories.isEmpty else { return reflections }

        // Most common feeling
        let moodCounts = Dictionary(grouping: weekMemories, by: { $0.mood })
        if let topMood = moodCounts.max(by: { $0.value.count < $1.value.count }) {
            let moodLabel = topMood.key.label.lowercased()
            let count = topMood.value.count
            if count > 1 {
                reflections.append("You felt \(moodLabel) most often this week — \(count) times out of \(weekMemories.count) entries.")
            } else {
                reflections.append("Your feelings were varied this week. No single mood stood out.")
            }
        }

        // Most common body area
        let bodyCounts = Dictionary(grouping: weekMemories, by: { $0.bodyArea })
        if let topBody = bodyCounts.max(by: { $0.value.count < $1.value.count }) {
            if topBody.key == .fullBody {
                reflections.append("Most of your entries were about how your whole body felt.")
            } else {
                reflections.append("Your \(topBody.key.label.lowercased()) area came up \(topBody.value.count > 1 ? "a few times" : "once") this week.")
            }
        }

        // Intensity pattern
        let highCount = weekMemories.filter { $0.intensity == .high }.count
        let lowCount = weekMemories.filter { $0.intensity == .low }.count
        if highCount > weekMemories.count / 2 {
            reflections.append("Several entries had higher intensity. It might have been a demanding week.")
        } else if lowCount > weekMemories.count / 2 {
            reflections.append("Most entries were low intensity. Your body seemed relatively at ease.")
        } else {
            reflections.append("Your intensity levels were mixed — some easier moments, some tougher ones.")
        }

        // Time of day
        let calendar = Calendar.current
        var morning = 0, afternoon = 0, evening = 0, night = 0
        for m in weekMemories {
            let hour = calendar.component(.hour, from: m.date)
            switch hour {
            case 6..<12: morning += 1
            case 12..<17: afternoon += 1
            case 17..<21: evening += 1
            default: night += 1
            }
        }
        let maxTime = max(morning, afternoon, evening, night)
        if maxTime > 1 {
            let period: String
            switch maxTime {
            case morning: period = "mornings"
            case afternoon: period = "afternoons"
            case evening: period = "evenings"
            default: period = "nighttime"
            }
            reflections.append("You tended to log entries during the \(period).")
        }

        // Triggers
        let allTriggers = weekMemories.flatMap { $0.triggers }
        if !allTriggers.isEmpty {
            let triggerCounts = Dictionary(grouping: allTriggers, by: { $0 })
            if let topTrigger = triggerCounts.max(by: { $0.value.count < $1.value.count }) {
                reflections.append("\"\(topTrigger.key.label)\" was your most noted trigger this week.")
            }
        }

        return reflections
    }

    // MARK: - Helpers

    private var dateRangeString: String {
        let end = Date()
        let start = Calendar.current.date(byAdding: .day, value: -7, to: end) ?? end
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return "\(formatter.string(from: start)) – \(formatter.string(from: end))"
    }

    private func shortDay(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        return formatter.string(from: date)
    }
}

// MARK: - Reflection Bubble

struct ReflectionBubble: View {
    let text: String

    var body: some View {
        Text(text)
            .font(AppTypography.body)
            .foregroundStyle(AppColors.textPrimary)
            .lineSpacing(4)
            .padding(AppSpacing.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(AppColors.backgroundSecondary)
            )
    }
}
