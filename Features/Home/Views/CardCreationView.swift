import SwiftUI

struct CardCreationView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var vm = CardCreationViewModel()
    var onSave: (Memory) -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress bar
                progressBar
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                // Step header
                VStack(spacing: 4) {
                    Text("Step \(vm.currentStep + 1) of \(vm.totalSteps)")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Color(.tertiaryLabel))

                    Text(vm.currentStepTitle)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(Color(.label))
                }
                .padding(.top, 20)
                .padding(.bottom, 8)

                // Card content
                ScrollView {
                    cardContent
                        .id(vm.currentStep)
                        .transition(.asymmetric(
                            insertion: .move(edge: .trailing).combined(with: .opacity),
                            removal: .move(edge: .leading).combined(with: .opacity)
                        ))
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                        .padding(.bottom, 32)
                }

                Spacer(minLength: 0)

                // Next / Save
                actionButton
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
            }
            .background(AppColors.dynamicGroupedBackground.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(Color(.secondaryLabel))
                }
            }
        }
    }

    // MARK: - Progress Bar

    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(.tertiarySystemFill))
                    .frame(height: 4)

                Capsule()
                    .fill(Color(.label))
                    .frame(width: geo.size.width * vm.stepProgress, height: 4)
                    .animation(.easeInOut(duration: 0.3), value: vm.currentStep)
            }
        }
        .frame(height: 4)
    }

    // MARK: - Action Button

    private var actionButton: some View {
        Button {
            HapticManager.shared.buttonTap()
            if vm.isLastStep {
                onSave(vm.buildMemory())
                dismiss()
            } else {
                withAnimation(.easeInOut(duration: 0.35)) {
                    vm.nextStep()
                }
            }
        } label: {
            Text(vm.isLastStep ? "Save Card" : "Next")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(AppColors.primary)
                )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Card Content

    @ViewBuilder
    private var cardContent: some View {
        switch vm.currentStep {
        case 0: symptomCard
        case 1: energyCard
        case 2: sleepCard
        case 3: medicationCard
        case 4: triggerCard
        case 5: mentalStateCard
        case 6: observationCard
        default: EmptyView()
        }
    }

    // MARK: - 1. Symptom

    private var symptomCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("Where do you feel it?")
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                ForEach(BodyArea.allCases) { area in
                    pill(area.label, icon: area.icon, on: vm.symptomBodyArea == area) {
                        vm.symptomBodyArea = area
                    }
                }
            }

            subtitle("What does it feel like?")
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                ForEach(Sensation.allCases) { s in
                    pill(s.label, icon: s.icon, on: vm.symptomSensation == s) { vm.symptomSensation = s }
                }
            }

            subtitle("Intensity")
            VStack(spacing: 12) {
                Slider(value: Binding(
                    get: { vm.symptomIntensity.value },
                    set: { newValue in
                        if abs(newValue - vm.symptomIntensity.value) > 0.1 {
                             HapticManager.shared.selectionChanged()
                        }
                        vm.symptomIntensity = Intensity(newValue)
                    }
                ), in: 0...1)
                .tint(AppColors.primary)

                HStack {
                    Text("Low")
                    Spacer()
                    Text("Medium")
                    Spacer()
                    Text("High")
                }
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(Color(.tertiaryLabel))
            }
            .padding(.horizontal, 4)
        }
    }

    // MARK: - 2. Energy

    private var energyCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("How is your energy?")
            HStack(spacing: 10) {
                ForEach(1...5, id: \.self) { level in
                    Button {
                        HapticManager.shared.selectionChanged()
                        vm.energyLevel = level
                    } label: {
                        Text("\(level)")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundStyle(vm.energyLevel == level ? .white : Color(.label))
                            .frame(maxWidth: .infinity).frame(height: 56)
                            .background(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(vm.energyLevel == level ? AppColors.adaptiveSelectionBackground : Color(.secondarySystemGroupedBackground))
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            HStack {
                Text("Low").font(.system(size: 13, weight: .medium)).foregroundStyle(Color(.tertiaryLabel))
                Spacer()
                Text("High").font(.system(size: 13, weight: .medium)).foregroundStyle(Color(.tertiaryLabel))
            }
            subtitle("Short note (optional)")
            noteField($vm.energyNote, placeholder: "How does your body feel?")
        }
    }

    // MARK: - 3. Sleep

    private var sleepCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("How did you sleep?")
            HStack(spacing: 10) {
                ForEach(SleepFeeling.allCases) { f in
                    pill(f.label, icon: f.icon, on: vm.sleepFeeling == f) { vm.sleepFeeling = f }
                }
            }
            subtitle("Hours of sleep")
            VStack(spacing: 12) {
                Text(String(format: "%.1f hours", vm.sleepHours))
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(.label))
                    .frame(maxWidth: .infinity)
                Slider(value: $vm.sleepHours, in: 0...14, step: 0.5).tint(AppColors.primary)
                HStack {
                    Text("0h").font(.system(size: 12)).foregroundStyle(Color(.tertiaryLabel))
                    Spacer()
                    Text("14h").font(.system(size: 12)).foregroundStyle(Color(.tertiaryLabel))
                }
            }
        }
    }

    // MARK: - 4. Medication

    private var medicationCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("Did you take any medicine?")
            HStack(spacing: 10) {
                pill("Yes", on: vm.tookMedicine) { vm.tookMedicine = true }
                pill("No", on: !vm.tookMedicine) { vm.tookMedicine = false }
            }
            subtitle("How much relief?")
            HStack(spacing: 10) {
                ForEach(ReliefLevel.allCases) { l in
                    pill(l.label, on: vm.reliefLevel == l) { vm.reliefLevel = l }
                }
            }
            subtitle("Side effects (optional)")
            noteField($vm.sideEffect, placeholder: "Any side effects noticed")
        }
    }

    // MARK: - 5. Triggers

    private var triggerCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("Any possible triggers?")
            Text("Select up to 3").font(.system(size: 14)).foregroundStyle(Color(.tertiaryLabel))
            VStack(spacing: 10) {
                ForEach(ContextTrigger.allCases) { t in
                    Button {
                        HapticManager.shared.selectionChanged()
                        withAnimation(.easeInOut(duration: 0.15)) { vm.toggleTrigger(t) }
                    } label: {
                        HStack(spacing: 14) {
                            Image(systemName: t.icon)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(vm.selectedTriggers.contains(t) ? .white : Color(.secondaryLabel))
                                .frame(width: 28)
                            Text(t.label)
                                .font(.system(size: 17, weight: .medium))
                                .foregroundStyle(vm.selectedTriggers.contains(t) ? .white : Color(.label))
                            Spacer()
                            if vm.selectedTriggers.contains(t) {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(.white)
                            }
                        }
                        .padding(.horizontal, 16).padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(vm.selectedTriggers.contains(t) ? AppColors.adaptiveSelectionBackground : Color(.secondarySystemGroupedBackground))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    // MARK: - 6. Mental State

    private var mentalStateCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("How does your mind feel?")
            VStack(spacing: 10) {
                ForEach(MentalState.allCases) { s in
                    pill(s.label, icon: s.icon, on: vm.mentalState == s, full: true) { vm.mentalState = s }
                }
            }
        }
    }

    // MARK: - 7. Observation

    private var observationCard: some View {
        VStack(alignment: .leading, spacing: 28) {
            subtitle("Anything else to note?")
            Text("Keep it brief.").font(.system(size: 14)).foregroundStyle(Color(.tertiaryLabel))
            noteField($vm.observation, placeholder: "e.g. Body felt heavier today")
        }
    }

    // MARK: - Reusable

    private func subtitle(_ t: String) -> some View {
        Text(t).font(.system(size: 15, weight: .semibold)).foregroundStyle(Color(.secondaryLabel))
    }

    private func pill(_ label: String, icon: String? = nil, on: Bool, full: Bool = false, action: @escaping () -> Void) -> some View {
        Button {
            HapticManager.shared.selectionChanged()
            withAnimation(.easeInOut(duration: 0.15)) { action() }
        } label: {
            HStack(spacing: 8) {
                if let icon { Image(systemName: icon).font(.system(size: 15, weight: .medium)) }
                Text(label).font(.system(size: 15, weight: .medium))
            }
            .foregroundStyle(on ? .white : Color(.label))
            .frame(maxWidth: full ? .infinity : nil).frame(minHeight: 50).frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(on ? AppColors.adaptiveSelectionBackground : Color(.secondarySystemGroupedBackground))
            )
        }
        .buttonStyle(.plain)
    }

    private func noteField(_ text: Binding<String>, placeholder: String) -> some View {
        VStack(alignment: .trailing, spacing: 6) {
            TextField(placeholder, text: text, axis: .vertical)
                .font(.system(size: 16)).lineLimit(2...3)
                .padding(14)
                .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color(.secondarySystemGroupedBackground)))
                .onChange(of: text.wrappedValue) { _, v in
                    var c = v; vm.clampText(&c); text.wrappedValue = c
                }
            Text("\(text.wrappedValue.count)/\(vm.maxNoteLength)")
                .font(.system(size: 12)).foregroundStyle(Color(.tertiaryLabel))
        }
    }
}
