import SwiftUI

struct MemoryDetailView: View {
    let memory: Memory

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Mood gradient header
                headerSection

                // Structured content
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    // Note
                    if !memory.note.isEmpty {
                        noteSection
                    }

                    Divider()

                    // Feeling + Intensity
                    feelingIntensitySection

                    Divider()

                    // Body Area
                    bodyAreaSection

                    // Triggers
                    if !memory.triggers.isEmpty {
                        Divider()
                        triggersSection
                    }

                    // Health Tags
                    if !memory.healthTags.isEmpty {
                        Divider()
                        healthTagsSection
                    }

                    Divider()

                    // XP
                    xpSection
                }
                .padding(.horizontal, AppSpacing.screenPadding)
                .padding(.top, AppSpacing.lg)
            }
        }
        .background(AppColors.backgroundPrimary)
        .navigationTitle("Health Card")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Header

    private var headerSection: some View {
        ZStack(alignment: .bottomLeading) {
            Rectangle()
                .fill(memory.mood.gradient)
                .frame(height: 160)

            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    HStack(spacing: AppSpacing.sm) {
                        Image(systemName: memory.mood.icon)
                            .font(.system(size: 28, weight: .medium))
                            .foregroundStyle(.white)

                        // Intensity badge
                        HStack(spacing: 4) {
                            Circle()
                                .fill(.white.opacity(0.9))
                                .frame(width: 8, height: 8)
                            Text(memory.intensity.label)
                                .font(AppTypography.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(.white.opacity(0.2))
                        )
                    }

                    Text(memory.summary)
                        .font(AppTypography.title3)
                        .foregroundStyle(.white)
                        .lineLimit(2)

                    Text(memory.formattedDate)
                        .font(AppTypography.caption)
                        .foregroundStyle(.white.opacity(0.75))
                }

                Spacer()

                // Body area icon
                Image(systemName: memory.bodyArea.icon)
                    .font(.system(size: 28))
                    .foregroundStyle(.white.opacity(0.6))
            }
            .padding(AppSpacing.screenPadding)
        }
    }

    // MARK: - Note

    private var noteSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Label("Note", systemImage: "text.quote")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            Text(memory.note)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.textPrimary)
                .padding(AppSpacing.md)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous)
                        .fill(memory.mood.color.opacity(0.06))
                )
        }
    }

    // MARK: - Feeling + Intensity

    private var feelingIntensitySection: some View {
        HStack(spacing: AppSpacing.xl) {
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text("Feeling")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textTertiary)

                HStack(spacing: AppSpacing.sm) {
                    Image(systemName: memory.mood.icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(memory.mood.color)
                    Text(memory.mood.label)
                        .font(AppTypography.headline)
                        .foregroundStyle(memory.mood.color)
                }
            }

            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text("Intensity")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textTertiary)

                HStack(spacing: AppSpacing.sm) {
                    Image(systemName: memory.intensity.icon)
                        .font(.system(size: 18))
                        .foregroundStyle(memory.intensity.color)
                    Text(memory.intensity.label)
                        .font(AppTypography.headline)
                        .foregroundStyle(AppColors.textPrimary)
                }
            }
        }
    }

    // MARK: - Body Area

    private var bodyAreaSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("Body Area")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            HStack(spacing: AppSpacing.sm) {
                ZStack {
                    Circle()
                        .fill(memory.bodyArea.color.opacity(0.12))
                        .frame(width: 40, height: 40)

                    Image(systemName: memory.bodyArea.icon)
                        .font(.system(size: 18))
                        .foregroundStyle(memory.bodyArea.color)
                }

                Text(memory.bodyArea.label)
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.textPrimary)
            }
        }
    }

    // MARK: - Triggers

    private var triggersSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Label("Triggers", systemImage: "bolt.fill")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            FlowLayout(spacing: AppSpacing.sm) {
                ForEach(memory.triggers) { trigger in
                    HStack(spacing: 4) {
                        Image(systemName: trigger.icon)
                            .font(.system(size: 12))
                        Text(trigger.label)
                            .font(AppTypography.caption)
                    }
                    .foregroundStyle(trigger.color)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(
                        Capsule()
                            .fill(trigger.color.opacity(0.1))
                    )
                }
            }
        }
    }

    // MARK: - Health Tags

    private var healthTagsSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Label("Health Tags", systemImage: "tag.fill")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            FlowLayout(spacing: AppSpacing.sm) {
                ForEach(memory.healthTags) { tag in
                    HStack(spacing: 4) {
                        Image(systemName: tag.icon)
                            .font(.system(size: 12))
                        Text(tag.label)
                            .font(AppTypography.caption)
                    }
                    .foregroundStyle(tag.color)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(tag.color.opacity(0.1))
                    )
                }
            }
        }
    }

    // MARK: - XP

    private var xpSection: some View {
        HStack {
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)
            Text("\(memory.xpEarned) XP earned")
                .font(AppTypography.headline)
                .foregroundStyle(AppColors.textPrimary)
        }
        .padding(AppSpacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous)
                .fill(Color.yellow.opacity(0.08))
        )
    }
}
