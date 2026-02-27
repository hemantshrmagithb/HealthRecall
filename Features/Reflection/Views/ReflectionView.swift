import SwiftUI

// MARK: - Range Segment

private enum ReflectionRange: Int, CaseIterable, Identifiable {
    case week = 7, twoWeeks = 14, month = 28
    var id: Int { rawValue }
    var label: String {
        switch self {
        case .week:     return "7 Days"
        case .twoWeeks: return "14 Days"
        case .month:    return "28 Days"
        }
    }
}

// MARK: - Reflection Model

private struct Reflection: Identifiable {
    let id = UUID()
    let text: String
}

// MARK: - View

struct ReflectionView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var range: ReflectionRange = .week

    // MARK: Filtered memories

    private var filtered: [Memory] {
        let cutoff = Calendar.current.date(byAdding: .day, value: -range.rawValue, to: Date()) ?? Date()
        return appEnv.memories.filter { $0.date >= cutoff }
    }

    // MARK: Body

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {

                // Title
                Text("Reflection")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(Color(.label))
                    .padding(.top, 16)
                    .padding(.bottom, 6)

                // Subtitle
                Text("A quiet look at your recent patterns")
                    .font(.system(size: 15))
                    .foregroundStyle(Color(.tertiaryLabel))
                    .padding(.bottom, 28)

                // Segmented picker
                Picker("Range", selection: $range) {
                    ForEach(ReflectionRange.allCases) { r in
                        Text(r.label).tag(r)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.bottom, 32)

                // Content
                if filtered.isEmpty {
                    emptyState
                } else {
                    reflectionCards
                }

                Spacer(minLength: 48)

                // Disclaimer
                Text("These are observations, not medical advice.")
                    .font(.system(size: 13))
                    .foregroundStyle(Color(.quaternaryLabel))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.bottom, 24)
            }
            .padding(.horizontal, 20)
        }
        .background(AppColors.dynamicBackground.ignoresSafeArea())
    }

    // MARK: - Reflection Cards

    private var reflectionCards: some View {
        VStack(spacing: 16) {
            ForEach(generateReflections()) { reflection in
                reflectionCard(reflection.text)
            }
        }
    }

    private func reflectionCard(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 17))
            .foregroundStyle(Color(.label))
            .lineSpacing(5)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer().frame(height: 40)
            Image(systemName: "square.text.square.fill")
                .font(.system(size: 40, weight: .light))
                .foregroundStyle(Color(.tertiaryLabel))
            Text("Nothing here yet")
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(Color(.secondaryLabel))
            Text("Log health cards to see\nyour patterns here.")
                .font(.system(size: 15))
                .foregroundStyle(Color(.tertiaryLabel))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
            Spacer().frame(height: 40)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Reflection Generation

    private func generateReflections() -> [Reflection] {
        guard !filtered.isEmpty else { return [] }

        var results: [Reflection] = []
        let count = filtered.count
        let days = range.rawValue

        // 1. Entry count
        let noun = count == 1 ? "entry" : "entries"
        results.append(Reflection(text: "You logged \(count) \(noun) over the past \(days) days."))

        // 2. Most common body area
        let bodyCounts = Dictionary(grouping: filtered, by: { $0.bodyArea })
        if let top = bodyCounts.max(by: { $0.value.count < $1.value.count }) {
            let distinctAreas = bodyCounts.keys.count
            if distinctAreas >= 4 {
                results.append(Reflection(
                    text: "Your experiences were varied. No single area stood out."
                ))
            } else if top.value.count > 1 {
                results.append(Reflection(
                    text: "You most often logged sensations related to the \(top.key.label.lowercased()) area."
                ))
            }
        }

        // 3. Most common trigger
        let allTriggers = filtered.flatMap(\.contextTriggers)
        if !allTriggers.isEmpty {
            let trigCounts = Dictionary(grouping: allTriggers, by: { $0 })
            if let topTrig = trigCounts.max(by: { $0.value.count < $1.value.count }), topTrig.value.count > 1 {
                results.append(Reflection(
                    text: "\(topTrig.key.label) appeared as a recurring context in your entries."
                ))
            }
        }

        // 4. Usual time of day
        if let time = usualTimeOfDay() {
            results.append(Reflection(
                text: "Your entries appeared more frequent in the \(time.lowercased())."
            ))
        }

        // 5. Sleep observations
        let nonRested = filtered.filter { $0.sleepFeeling != .rested }
        if nonRested.count >= 2 {
            results.append(Reflection(
                text: "Sleep-related notes appeared several times."
            ))
        }

        // 6. Mental state tendency
        let mentalCounts = Dictionary(grouping: filtered, by: { $0.mentalState })
        if let topMental = mentalCounts.max(by: { $0.value.count < $1.value.count }),
           topMental.key != .neutral, topMental.value.count > 1 {
            results.append(Reflection(
                text: "You noted feeling \(topMental.key.label.lowercased()) more often than usual."
            ))
        }

        // 7. Energy tendency
        let avgEnergy = Double(filtered.map(\.energyLevel).reduce(0, +)) / Double(count)
        if avgEnergy < 2.5 {
            results.append(Reflection(
                text: "Your energy levels leaned lower during this period."
            ))
        }

        return results
    }

    // MARK: - Helpers

    private func usualTimeOfDay() -> String? {
        guard !filtered.isEmpty else { return nil }
        let cal = Calendar.current
        var m = 0, a = 0, e = 0, n = 0
        for entry in filtered {
            switch cal.component(.hour, from: entry.date) {
            case 6..<12:  m += 1
            case 12..<17: a += 1
            case 17..<21: e += 1
            default:      n += 1
            }
        }
        let mx = max(m, a, e, n)
        guard mx > 1 else { return nil }
        if mx == m { return "Mornings" }
        if mx == a { return "Afternoons" }
        if mx == e { return "Evenings" }
        return "Nights"
    }
}
