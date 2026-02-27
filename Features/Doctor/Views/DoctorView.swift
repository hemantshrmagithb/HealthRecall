import SwiftUI

struct DoctorView: View {
    @Environment(AppEnvironment.self) private var appEnv

    var body: some View {
        ZStack {
            // Root background expanding to full screen
            AppColors.dynamicBackground
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: AppSpacing.lg) {
                    headerSection

                    if appEnv.memories.isEmpty {
                        emptyState
                    } else {
                        frequencySection
                        bodyAreaSection
                        triggerSection
                        timeSection
                    }

                    privacyFooter
                }
                .padding(.horizontal, 20)
                .padding(.bottom, AppSpacing.xl)
                .frame(maxWidth: .infinity) // Ensure content can center or expand
            }
        }
        .navigationTitle("Health Recall")
        .navigationBarTitleDisplayMode(.inline)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Image(systemName: "heart.text.clipboard")
                .font(.system(size: 36)).foregroundStyle(.secondary)
            Text("Health Summary")
                .font(.system(size: 22, weight: .bold)).foregroundStyle(.primary)
            Text("A factual overview of your entries.\nDesigned for quick reference.")
                .font(.system(size: 14)).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, AppSpacing.lg)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Text("No entries yet").font(.system(size: 17, weight: .medium)).foregroundStyle(.secondary)
            Text("Add health cards to see\nyour summary here.").font(.system(size: 15)).foregroundStyle(.tertiary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, AppSpacing.xl)
    }

    private var frequencySection: some View {
        RecallCard(title: "Frequency", icon: "calendar") {
            VStack(spacing: 12) {
                freqRow("Last 7 Days", 7)
                Divider()
                freqRow("Last 14 Days", 14)
                Divider()
                freqRow("Last 28 Days", 28)
            }
        }
    }

    private func freqRow(_ label: String, _ days: Int) -> some View {
        let cutoff = Calendar.current.date(byAdding: .day, value: -days, to: Date()) ?? Date()
        let count = appEnv.memories.filter { $0.date >= cutoff }.count
        return HStack {
            Text(label).font(.system(size: 15)).foregroundStyle(.primary)
            Spacer()
            Text("\(count) entr\(count == 1 ? "y" : "ies")")
                .font(.system(size: 15, weight: .medium)).foregroundStyle(.secondary)
        }
    }

    private var bodyAreaSection: some View {
        RecallCard(title: "Body Areas", icon: "figure.stand") {
            let grouped = Dictionary(grouping: appEnv.memories, by: { $0.bodyArea })
            let sorted = grouped.sorted { $0.value.count > $1.value.count }
            VStack(spacing: 8) {
                ForEach(sorted.prefix(4), id: \.key) { area, entries in
                    RecallRow(icon: area.icon, label: area.label, value: "\(entries.count)", color: area.color)
                }
            }
        }
    }

    private var triggerSection: some View {
        let all = appEnv.memories.flatMap(\.contextTriggers)
        return Group {
            if !all.isEmpty {
                RecallCard(title: "Common Triggers", icon: "exclamationmark.triangle.fill") {
                    let grouped = Dictionary(grouping: all, by: { $0 })
                    let sorted = grouped.sorted { $0.value.count > $1.value.count }
                    VStack(spacing: 8) {
                        ForEach(sorted.prefix(4), id: \.key) { trigger, entries in
                            RecallRow(icon: trigger.icon, label: trigger.label, value: "\(entries.count)", color: Color(.secondaryLabel))
                        }
                    }
                }
            }
        }
    }

    private var timeSection: some View {
        RecallCard(title: "Time of Day", icon: "clock.fill") {
            let (m, a, e, n) = timePat()
            VStack(spacing: 8) {
                RecallRow(icon: nil, label: "Morning", value: "\(m)", color: .primary)
                RecallRow(icon: nil, label: "Afternoon", value: "\(a)", color: .primary)
                RecallRow(icon: nil, label: "Evening", value: "\(e)", color: .primary)
                RecallRow(icon: nil, label: "Night", value: "\(n)", color: .primary)
            }
        }
    }

    private var privacyFooter: some View {
        HStack(spacing: 8) {
            Image(systemName: "lock.shield.fill").font(.system(size: 14)).foregroundStyle(.tertiary)
            Text("All data stored locally. Nothing is shared.").font(.system(size: 12)).foregroundStyle(.tertiary)
        }
        .padding(.top, 12)
    }

    private func timePat() -> (Int, Int, Int, Int) {
        var m = 0, a = 0, e = 0, n = 0
        for mem in appEnv.memories {
            switch Calendar.current.component(.hour, from: mem.date) {
            case 6..<12: m += 1; case 12..<17: a += 1; case 17..<21: e += 1; default: n += 1
            }
        }
        return (m, a, e, n)
    }
}

struct RecallCard<Content: View>: View {
    let title: String; let icon: String; @ViewBuilder let content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: icon).font(.system(size: 15, weight: .semibold)).foregroundStyle(.primary)
            content
        }
        .padding(16).frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.systemBackground)))
    }
}

struct RecallRow: View {
    var icon: String?; let label: String; let value: String; let color: Color
    var body: some View {
        HStack(spacing: 8) {
            if let icon { Image(systemName: icon).font(.system(size: 14)).foregroundStyle(color).frame(width: 24) }
            Text(label).font(.system(size: 15)).foregroundStyle(.primary)
            Spacer()
            Text(value).font(.system(size: 15, weight: .medium)).foregroundStyle(.secondary)
        }
    }
}
