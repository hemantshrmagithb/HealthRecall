import SwiftUI

// MARK: - Time Range

enum ReflectionTimeRange: Int, CaseIterable, Identifiable {
    case week = 7
    case twoWeeks = 14
    case month = 30

    var id: Int { rawValue }

    var label: String {
        switch self {
        case .week: return "7 Days"
        case .twoWeeks: return "14 Days"
        case .month: return "30 Days"
        }
    }
}

// MARK: - Reflection View

struct ReflectionView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var selectedRange: ReflectionTimeRange = .week

    // MARK: - Filtered Data

    private var filteredMemories: [Memory] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -selectedRange.rawValue, to: Date()) ?? Date()
        return appEnv.memories.filter { $0.date >= cutoff }
    }

    // MARK: - Computed Insights

    private var totalObservations: Int {
        filteredMemories.count
    }

    private var typicalIntensity: Intensity? {
        guard !filteredMemories.isEmpty else { return nil }
        let counts: [Intensity: Int] = Dictionary(
            filteredMemories.map { ($0.intensity, 1) },
            uniquingKeysWith: +
        )
        return counts.max(by: { $0.value < $1.value })?.key
    }

    private var averageIntensityValue: Double {
        guard !filteredMemories.isEmpty else { return 0 }
        let sum = filteredMemories.reduce(0.0) { acc, m in
            switch m.intensity {
            case .low: return acc + 1.0
            case .medium: return acc + 2.0
            case .high: return acc + 3.0
            }
        }
        return sum / Double(filteredMemories.count)
    }

    private var intensityLabel: String {
        guard typicalIntensity != nil else { return "—" }
        let avg = averageIntensityValue
        if avg < 1.5 { return "low" }
        else if avg < 2.5 { return "moderate" }
        else { return "elevated" }
    }

    // MARK: - Body

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 0) {
                // Header
                headerSection
                    .padding(.bottom, 28)

                // Time Range Picker
                timeRangePicker
                    .padding(.bottom, 32)

                // Unified Reflection Container
                reflectionContainer
                    .padding(.bottom, 24)

                // Disclaimer
                disclaimerSection
                    .padding(.bottom, 40)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
        .background(Color(.systemBackground).ignoresSafeArea())
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Reflection")
                .font(.system(size: 34, weight: .bold, design: .default))
                .foregroundStyle(AppColors.textPrimary)

            Text("Your recent health patterns")
                .font(.system(size: 15, weight: .regular, design: .default))
                .foregroundStyle(AppColors.textTertiary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 12)
    }

    // MARK: - Time Range Picker

    private var timeRangePicker: some View {
        HStack(spacing: 0) {
            ForEach(ReflectionTimeRange.allCases) { range in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedRange = range
                    }
                } label: {
                    Text(range.label)
                        .font(.system(size: 13, weight: selectedRange == range ? .semibold : .medium))
                        .foregroundStyle(
                            selectedRange == range
                            ? Color(.systemBackground)
                            : AppColors.textSecondary
                        )
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 9, style: .continuous)
                                .fill(selectedRange == range ? AppColors.textPrimary : Color.clear)
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(.tertiarySystemFill))
        )
    }

    // MARK: - Reflection Container

    private var reflectionContainer: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Container header
            containerHeader
                .padding(.bottom, 20)

            // Divider
            Rectangle()
                .fill(Color(.separator).opacity(0.4))
                .frame(height: 1)
                .padding(.bottom, 20)

            // Dynamic content
            if totalObservations == 0 {
                emptyStateContent
            } else if totalObservations <= 3 {
                limitedDataContent
            } else {
                richDataContent
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
                .shadow(
                    color: Color.primary.opacity(0.06),
                    radius: 16, x: 0, y: 4
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color(.separator).opacity(0.3), lineWidth: 1)
        )
    }

    // MARK: - Container Header

    private var containerHeader: some View {
        HStack(alignment: .center, spacing: 12) {
            // Icon
            ZStack {
                Circle()
                    .fill(AppColors.primary.opacity(0.12))
                    .frame(width: 40, height: 40)
                Image(systemName: "waveform.path.ecg")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(AppColors.primary)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Health Insights")
                    .font(.system(size: 17, weight: .semibold, design: .default))
                    .foregroundStyle(AppColors.textPrimary)

                Text(dateRangeString)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundStyle(AppColors.textTertiary)
            }

            Spacer()

            // Observation count badge
            if totalObservations > 0 {
                Text("\(totalObservations)")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(AppColors.textPrimary)
                    .padding(.trailing, 4)
            }
        }
    }

    // MARK: - Empty State

    private var emptyStateContent: some View {
        VStack(spacing: 16) {
            Image(systemName: "chart.line.text.clipboard")
                .font(.system(size: 32, weight: .light))
                .foregroundStyle(AppColors.textTertiary)
                .padding(.top, 8)

            VStack(spacing: 8) {
                Text("No entries recorded yet")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(AppColors.textSecondary)

                Text("Tracking helps reveal patterns. Start logging observations to see personalized health insights here.")
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(AppColors.textTertiary)
                    .lineSpacing(4)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
    }

    // MARK: - Limited Data

    private var limitedDataContent: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Stats row
            statsRow

            // Message
            VStack(alignment: .leading, spacing: 8) {
                insightText(
                    "You recorded \(totalObservations) observation\(totalObservations == 1 ? "" : "s") in the last \(selectedRange.rawValue) days."
                )

                if let intensity = typicalIntensity {
                    insightText(
                        "Typical intensity appears \(intensity.label.lowercased())."
                    )
                }

                Text("More entries may reveal clearer patterns.")
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(AppColors.textTertiary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    // MARK: - Rich Data

    private var richDataContent: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Stats row
            statsRow

            // Divider
            Rectangle()
                .fill(Color(.separator).opacity(0.3))
                .frame(height: 1)

            // Insights
            VStack(alignment: .leading, spacing: 10) {
                insightText(
                    "You logged \(totalObservations) observations in the last \(selectedRange.rawValue) days."
                )

                insightText(
                    "Typical intensity is \(intensityLabel)."
                )

                Text(trendMessage)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(AppColors.textSecondary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                if let topTrigger = topTriggerLabel {
                    insightText("Most noted factor: \(topTrigger).")
                }
            }
        }
    }

    // MARK: - Stats Row

    private var statsRow: some View {
        HStack(spacing: 0) {
            statItem(
                value: "\(totalObservations)",
                label: "Logged",
                icon: "note.text",
                color: AppColors.primary
            )

            // Vertical separator
            Rectangle()
                .fill(Color(.separator).opacity(0.3))
                .frame(width: 1, height: 40)

            statItem(
                value: intensityLabel.capitalized,
                label: "Intensity",
                icon: "gauge.with.dots.needle.33percent",
                color: typicalIntensity?.color ?? AppColors.textTertiary
            )

            // Vertical separator
            Rectangle()
                .fill(Color(.separator).opacity(0.3))
                .frame(width: 1, height: 40)

            statItem(
                value: frequencyLabel,
                label: "Frequency",
                icon: "calendar",
                color: AppColors.accent
            )
        }
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(.tertiarySystemGroupedBackground))
        )
    }

    private func statItem(value: String, label: String, icon: String, color: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(color)

            Text(value)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundStyle(AppColors.textPrimary)

            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(AppColors.textTertiary)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Insight Text Helper

    private func insightText(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 15, weight: .regular))
            .foregroundStyle(AppColors.textSecondary)
            .lineSpacing(4)
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Disclaimer

    private var disclaimerSection: some View {
        HStack(spacing: 8) {
            Image(systemName: "info.circle")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(AppColors.textTertiary)

            Text("These reflections are observations, not medical advice.")
                .font(.system(size: 13, weight: .regular))
                .foregroundStyle(AppColors.textTertiary)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    // MARK: - Computed Helpers

    private var dateRangeString: String {
        let end = Date()
        let start = Calendar.current.date(byAdding: .day, value: -selectedRange.rawValue, to: end) ?? end
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return "\(formatter.string(from: start)) – \(formatter.string(from: end))"
    }

    private var frequencyLabel: String {
        guard totalObservations > 0 else { return "—" }
        let perWeek = Double(totalObservations) / (Double(selectedRange.rawValue) / 7.0)
        if perWeek < 1.0 { return "Rare" }
        else if perWeek < 3.0 { return "Sparse" }
        else if perWeek < 5.0 { return "Regular" }
        else { return "Frequent" }
    }

    private var trendMessage: String {
        let highCount = filteredMemories.filter { $0.intensity == .high }.count
        let lowCount = filteredMemories.filter { $0.intensity == .low }.count
        let total = filteredMemories.count

        if lowCount > total / 2 {
            return "Symptoms appear infrequent and stable. Your recent entries suggest a calm period."
        } else if highCount > total / 2 {
            return "Several entries show elevated intensity. Consider monitoring closely or consulting a professional."
        } else {
            return "Your observations show a mixed pattern. Continued tracking will help clarify trends."
        }
    }

    private var topTriggerLabel: String? {
        let allTriggers = filteredMemories.flatMap { $0.triggers }
        guard !allTriggers.isEmpty else { return nil }
        let counts = Dictionary(grouping: allTriggers, by: { $0 })
        guard let top = counts.max(by: { $0.value.count < $1.value.count }) else { return nil }
        return top.key.label
    }
}
