import SwiftUI

struct MemoryListView: View {
    let memories: [Memory]
    @Binding var selectedMemory: Memory?

    var body: some View {
        if memories.isEmpty {
            emptyListView
        } else {
            ScrollView {
                LazyVStack(spacing: AppSpacing.sm) {
                    ForEach(memories) { memory in
                        HealthCardRow(
                            memory: memory,
                            isSelected: selectedMemory?.id == memory.id
                        )
                        .onTapGesture {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                                selectedMemory = memory
                            }
                        }
                    }
                }
                .padding(.horizontal, AppSpacing.md)
                .padding(.vertical, AppSpacing.sm)
            }
        }
    }

    private var emptyListView: some View {
        VStack(spacing: AppSpacing.md) {
            Image(systemName: "heart.text.clipboard")
                .font(.system(size: 44))
                .foregroundStyle(AppColors.textTertiary.opacity(0.6))

            Text("No Health Cards")
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.textSecondary)

            Text("Tap + to capture a\nhealth moment")
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.textTertiary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

// MARK: - Health Card Row

struct HealthCardRow: View {
    let memory: Memory
    let isSelected: Bool

    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Mood + Intensity indicator
            VStack(spacing: 4) {
                Image(systemName: memory.mood.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(memory.mood.color)
                    .frame(width: 36, height: 36)
                    .background(
                        Circle()
                            .fill(memory.mood.color.opacity(0.12))
                    )

                Circle()
                    .fill(memory.intensity.color)
                    .frame(width: 8, height: 8)
            }

            VStack(alignment: .leading, spacing: 4) {
                // Summary line
                Text(memory.summary)
                    .font(AppTypography.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(AppColors.textPrimary)
                    .lineLimit(1)

                // Note (if any)
                if !memory.note.isEmpty {
                    Text(memory.note)
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColors.textSecondary)
                        .lineLimit(1)
                }

                // Trigger chips + time
                HStack(spacing: AppSpacing.xs) {
                    // Body area icon
                    Image(systemName: memory.bodyArea.icon)
                        .font(.system(size: 11))
                        .foregroundStyle(memory.bodyArea.color)

                    ForEach(memory.triggers.prefix(2)) { trigger in
                        Text(trigger.label)
                            .font(.system(size: 10, weight: .medium, design: .rounded))
                            .foregroundStyle(trigger.color)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(
                                Capsule()
                                    .fill(trigger.color.opacity(0.1))
                            )
                    }

                    Spacer()

                    Text(memory.relativeDate)
                        .font(AppTypography.caption2)
                        .foregroundStyle(AppColors.textTertiary)
                }
            }

            // XP badge
            Text("+\(memory.xpEarned)")
                .font(.system(size: 11, weight: .bold, design: .rounded))
                .foregroundStyle(AppColors.primary)
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .background(
                    Capsule()
                        .fill(AppColors.primary.opacity(0.1))
                )
        }
        .padding(AppSpacing.md)
        .background(
            RoundedRectangle(cornerRadius: AppSpacing.cornerRadius, style: .continuous)
                .fill(isSelected ? memory.mood.color.opacity(0.08) : AppColors.cardBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: AppSpacing.cornerRadius, style: .continuous)
                        .stroke(isSelected ? memory.mood.color.opacity(0.25) : .clear, lineWidth: 1.5)
                )
        )
        .contentShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadius))
    }
}
