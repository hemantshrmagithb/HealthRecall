import SwiftUI

struct CardCreationView: View {
    @State private var vm = CardCreationViewModel()
    var onSave: (Memory) -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress bar
                progressBar
                    .padding(.horizontal, AppSpacing.screenPadding)
                    .padding(.top, AppSpacing.sm)

                // Step content
                stepContent
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                // Bottom controls
                bottomControls
                    .padding(.horizontal, AppSpacing.screenPadding)
                    .padding(.bottom, AppSpacing.lg)
            }
            .background(AppColors.backgroundPrimary)
            .navigationTitle("New Health Card")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Progress Bar

    private var progressBar: some View {
        HStack(spacing: 6) {
            ForEach(0..<vm.totalSteps, id: \.self) { step in
                Capsule()
                    .fill(step <= vm.currentStep ? vm.selectedMood.color : AppColors.textTertiary.opacity(0.2))
                    .frame(height: 4)
                    .animation(.spring(response: 0.35), value: vm.currentStep)
            }
        }
    }

    // MARK: - Step Content

    @ViewBuilder
    private var stepContent: some View {
        TabView(selection: $vm.currentStep) {
            feelingStep.tag(0)
            intensityBodyStep.tag(1)
            energyEnvironmentStep.tag(2)
            beforeAfterStep.tag(3)
            triggersStep.tag(4)
            noteStep.tag(5)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .animation(.spring(response: 0.4, dampingFraction: 0.85), value: vm.currentStep)
    }

    // MARK: - Step 1: Feeling

    private var feelingStep: some View {
        VStack(spacing: AppSpacing.xl) {
            Spacer()

            stepHeader(
                title: "How are you feeling?",
                subtitle: "Tap the emotion that matches right now"
            )

            // Mood icon grid — 3x2
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: AppSpacing.md),
                GridItem(.flexible(), spacing: AppSpacing.md),
                GridItem(.flexible(), spacing: AppSpacing.md)
            ], spacing: AppSpacing.md) {
                ForEach(MoodType.allCases) { mood in
                    FeelingButton(
                        mood: mood,
                        isSelected: vm.selectedMood == mood
                    ) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                            vm.selectedMood = mood
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.xl)

            Spacer()
            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }

    // MARK: - Step 2: Intensity + Body

    private var intensityBodyStep: some View {
        VStack(spacing: AppSpacing.xl) {
            Spacer()

            stepHeader(
                title: "How strong?",
                subtitle: "Select intensity and where you feel it"
            )

            // Intensity
            HStack(spacing: AppSpacing.md) {
                ForEach(Intensity.allCases) { intensity in
                    IntensityButton(
                        intensity: intensity,
                        isSelected: vm.selectedIntensity == intensity
                    ) {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            vm.selectedIntensity = intensity
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.lg)

            // Body area
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: AppSpacing.md),
                GridItem(.flexible(), spacing: AppSpacing.md),
                GridItem(.flexible(), spacing: AppSpacing.md)
            ], spacing: AppSpacing.md) {
                ForEach(BodyArea.allCases) { area in
                    BodyAreaButton(
                        area: area,
                        isSelected: vm.selectedBodyArea == area
                    ) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            vm.selectedBodyArea = area
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.xl)

            Spacer()
            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }

    // MARK: - Step 3: Energy & Environment

    private var energyEnvironmentStep: some View {
        VStack(spacing: AppSpacing.xl) {
            Spacer()

            stepHeader(
                title: "Energy & Environment",
                subtitle: "Energy impact and where you are"
            )

            // Energy Impact
            HStack(spacing: AppSpacing.md) {
                ForEach(EnergyImpact.allCases) { impact in
                    EnergyButton(
                        impact: impact,
                        isSelected: vm.selectedEnergyImpact == impact
                    ) {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            vm.selectedEnergyImpact = impact
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.lg)

            // Environment
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: AppSpacing.md),
                GridItem(.flexible(), spacing: AppSpacing.md)
            ], spacing: AppSpacing.md) {
                ForEach(MemoryEnvironment.allCases) { env in
                    EnvironmentButton(
                        env: env,
                        isSelected: vm.selectedEnvironment == env
                    ) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            vm.selectedEnvironment = env
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.xl)

            Spacer()
            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }

    // MARK: - Step 4: Before / After Feelings

    private var beforeAfterStep: some View {
        VStack(spacing: AppSpacing.lg) {
            Spacer()

            stepHeader(
                title: "Feeling Shift",
                subtitle: "How did this change your mood?"
            )

            VStack(spacing: AppSpacing.lg) {
                // Before
                VStack(spacing: AppSpacing.sm) {
                    Text("Before")
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColors.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, AppSpacing.lg)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: AppSpacing.md) {
                            ForEach(MoodType.allCases) { mood in
                                MiniMoodButton(mood: mood, isSelected: vm.beforeFeeling == mood) {
                                    withAnimation(.spring(response: 0.3)) {
                                        vm.beforeFeeling = vm.beforeFeeling == mood ? nil : mood
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, AppSpacing.lg)
                    }
                }

                // After
                VStack(spacing: AppSpacing.sm) {
                    Text("After")
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColors.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, AppSpacing.lg)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: AppSpacing.md) {
                            ForEach(MoodType.allCases) { mood in
                                MiniMoodButton(mood: mood, isSelected: vm.afterFeeling == mood) {
                                    withAnimation(.spring(response: 0.3)) {
                                        vm.afterFeeling = vm.afterFeeling == mood ? nil : mood
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, AppSpacing.lg)
                    }
                }
            }

            Spacer()
            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }

    // MARK: - Step 5: Triggers

    private var triggersStep: some View {
        VStack(spacing: AppSpacing.xl) {
            Spacer()

            stepHeader(
                title: "Any triggers?",
                subtitle: "Select up to 3 possible causes (optional)"
            )

            FlowLayout(spacing: AppSpacing.sm) {
                ForEach(Trigger.allCases) { trigger in
                    TriggerChip(
                        trigger: trigger,
                        isSelected: vm.selectedTriggers.contains(trigger),
                        isDisabled: !vm.selectedTriggers.contains(trigger) && vm.selectedTriggers.count >= 3
                    ) {
                        withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
                            vm.toggleTrigger(trigger)
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.lg)

            if !vm.selectedTriggers.isEmpty {
                Text("\(vm.selectedTriggers.count)/3 selected")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textTertiary)
                    .transition(.opacity)
            }

            Spacer()
            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }

    // MARK: - Step 6: Confidence & Note

    private var noteStep: some View {
        VStack(spacing: AppSpacing.xl) {
            Spacer()

            stepHeader(
                title: "Confidence & Note",
                subtitle: "How clear is this memory?"
            )

            // Confidence slider
            VStack(spacing: AppSpacing.sm) {
                HStack {
                    Text("Not Sure")
                        .font(AppTypography.caption2)
                        .foregroundStyle(AppColors.textTertiary)
                    Spacer()
                    Text("Very Clear")
                        .font(AppTypography.caption2)
                        .foregroundStyle(AppColors.textTertiary)
                }
                Slider(value: $vm.confidence, in: 0...1, step: 0.1)
                    .tint(vm.selectedMood.color)
            }
            .padding(.horizontal, AppSpacing.lg)

            VStack(spacing: AppSpacing.sm) {
                TextField("e.g. Mild headache after lunch", text: $vm.note)
                    .font(AppTypography.body)
                    .padding(AppSpacing.md)
                    .background(
                        RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous)
                            .fill(AppColors.backgroundSecondary)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous)
                            .stroke(vm.selectedMood.color.opacity(0.3), lineWidth: 1)
                    )
                    .submitLabel(.done)
                    .lineLimit(1)
                    .onChange(of: vm.note) { _, _ in
                        vm.clampNote()
                    }

                HStack {
                    Spacer()
                    Text("\(vm.note.count)/\(vm.maxNoteLength)")
                        .font(AppTypography.caption2)
                        .foregroundStyle(
                            vm.note.count >= vm.maxNoteLength
                                ? AppColors.error
                                : AppColors.textTertiary
                        )
                }
            }
            .padding(.horizontal, AppSpacing.lg)

            // Preview card
            cardPreview
                .padding(.horizontal, AppSpacing.lg)

            Spacer()
        }
        .padding(.horizontal, AppSpacing.screenPadding)
    }

    // MARK: - Card Preview

    private var cardPreview: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("Preview")
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textTertiary)

            HStack(spacing: AppSpacing.md) {
                // Mood icon
                Image(systemName: vm.selectedMood.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(vm.selectedMood.color)
                    .frame(width: 36, height: 36)
                    .background(
                        Circle()
                            .fill(vm.selectedMood.color.opacity(0.12))
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(vm.buildMemory().summary)
                        .font(AppTypography.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(AppColors.textPrimary)
                        .lineLimit(1)

                    if !vm.note.isEmpty {
                        Text(vm.note)
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.textSecondary)
                            .lineLimit(1)
                    }
                }

                Spacer()

                // Intensity dot
                Circle()
                    .fill(vm.selectedIntensity.color)
                    .frame(width: 10, height: 10)
            }
            .padding(AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: AppSpacing.cornerRadius, style: .continuous)
                    .fill(vm.selectedMood.color.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: AppSpacing.cornerRadius, style: .continuous)
                            .stroke(vm.selectedMood.color.opacity(0.15), lineWidth: 1)
                    )
            )
        }
    }

    // MARK: - Bottom Controls

    private var bottomControls: some View {
        HStack(spacing: AppSpacing.md) {
            // Back button
            if vm.currentStep > 0 {
                Button {
                    vm.previousStep()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(AppColors.textSecondary)
                        .frame(width: 48, height: 48)
                        .background(
                            Circle()
                                .fill(AppColors.backgroundSecondary)
                        )
                }
                .transition(.scale.combined(with: .opacity))
            }

            // Next / Save button
            Button {
                if vm.isLastStep {
                    let memory = vm.buildMemory()
                    onSave(memory)
                    vm.reset()
                } else {
                    vm.nextStep()
                }
            } label: {
                HStack(spacing: AppSpacing.sm) {
                    Text(vm.isLastStep ? "Save Card" : "Next")
                        .font(AppTypography.headline)

                    Image(systemName: vm.isLastStep ? "checkmark.circle.fill" : "arrow.right")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(vm.selectedMood.color)
                )
                .shadow(color: vm.selectedMood.color.opacity(0.25), radius: 8, y: 4)
            }
        }
        .animation(.spring(response: 0.3), value: vm.currentStep)
    }

    // MARK: - Helpers

    private func stepHeader(title: String, subtitle: String) -> some View {
        VStack(spacing: AppSpacing.sm) {
            Text(title)
                .font(AppTypography.title2)
                .foregroundStyle(AppColors.textPrimary)

            Text(subtitle)
                .font(AppTypography.subheadline)
                .foregroundStyle(AppColors.textTertiary)
        }
        .multilineTextAlignment(.center)
    }
}

// MARK: - Feeling Button

struct FeelingButton: View {
    let mood: MoodType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: mood.icon)
                    .font(.system(size: 28, weight: .medium))
                    .foregroundStyle(isSelected ? mood.color : AppColors.textTertiary)
                    .scaleEffect(isSelected ? 1.15 : 1.0)

                Text(mood.label)
                    .font(AppTypography.caption)
                    .fontWeight(isSelected ? .semibold : .regular)
                    .foregroundStyle(isSelected ? mood.color : AppColors.textTertiary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(isSelected ? mood.color.opacity(0.12) : AppColors.backgroundSecondary)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(isSelected ? mood.color.opacity(0.4) : .clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(mood.label) mood")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Intensity Button

struct IntensityButton: View {
    let intensity: Intensity
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: intensity.icon)
                    .font(.system(size: 22))
                    .foregroundStyle(isSelected ? .white : intensity.color)

                Text(intensity.label)
                    .font(AppTypography.caption)
                    .fontWeight(isSelected ? .semibold : .regular)
                    .foregroundStyle(isSelected ? .white : AppColors.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isSelected ? intensity.color : intensity.color.opacity(0.1))
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(intensity.accessibilityLabel)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Body Area Button

struct BodyAreaButton: View {
    let area: BodyArea
    let isSelected: Bool
    let action: () -> Void

    @State private var isPulsing = false

    var body: some View {
        Button(action: {
            action()
            isPulsing = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                isPulsing = false
            }
        }) {
            VStack(spacing: 6) {
                ZStack {
                    // Pulse ring
                    Circle()
                        .stroke(area.color.opacity(isSelected ? 0.3 : 0), lineWidth: 2)
                        .frame(width: 44, height: 44)
                        .scaleEffect(isPulsing ? 1.3 : 1.0)
                        .opacity(isPulsing ? 0 : 1)
                        .animation(.easeOut(duration: 0.3), value: isPulsing)

                    Image(systemName: area.icon)
                        .font(.system(size: 22))
                        .foregroundStyle(isSelected ? area.color : AppColors.textTertiary)
                }

                Text(area.label)
                    .font(AppTypography.caption2)
                    .foregroundStyle(isSelected ? area.color : AppColors.textTertiary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppSpacing.sm)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isSelected ? area.color.opacity(0.1) : Color.clear)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(isSelected ? area.color.opacity(0.3) : AppColors.textTertiary.opacity(0.15), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(area.label) body area")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Trigger Chip

struct TriggerChip: View {
    let trigger: Trigger
    let isSelected: Bool
    let isDisabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: trigger.icon)
                    .font(.system(size: 13))
                Text(trigger.label)
                    .font(AppTypography.caption)
            }
            .foregroundStyle(
                isSelected ? .white :
                isDisabled ? AppColors.textTertiary.opacity(0.5) :
                trigger.color
            )
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                Capsule()
                    .fill(isSelected ? trigger.color : trigger.color.opacity(0.08))
            )
            .scaleEffect(isSelected ? 1.02 : 1.0)
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .accessibilityLabel("\(trigger.label) trigger")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: - Energy Button

struct EnergyButton: View {
    let impact: EnergyImpact
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: impact.icon)
                    .font(.system(size: 20))
                    .foregroundStyle(isSelected ? .white : impact.color)

                Text(impact.label)
                    .font(AppTypography.caption)
                    .fontWeight(isSelected ? .semibold : .regular)
                    .foregroundStyle(isSelected ? .white : AppColors.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isSelected ? impact.color : impact.color.opacity(0.1))
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Environment Button

struct EnvironmentButton: View {
    let env: MemoryEnvironment
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: env.icon)
                    .font(.system(size: 16))
                Text(env.label)
                    .font(AppTypography.subheadline)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .foregroundStyle(isSelected ? env.color : AppColors.textSecondary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isSelected ? env.color.opacity(0.12) : AppColors.backgroundSecondary)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(isSelected ? env.color.opacity(0.4) : .clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Mini Mood Button

struct MiniMoodButton: View {
    let mood: MoodType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: mood.icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(isSelected ? mood.color : AppColors.textTertiary)
                    .scaleEffect(isSelected ? 1.1 : 1.0)
                Text(mood.label)
                    .font(.system(size: 10, weight: isSelected ? .medium : .regular))
                    .foregroundStyle(isSelected ? mood.color : AppColors.textTertiary)
            }
            .frame(width: 56, height: 56)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(isSelected ? mood.color.opacity(0.12) : AppColors.backgroundSecondary)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(isSelected ? mood.color.opacity(0.4) : .clear, lineWidth: 1.5)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
