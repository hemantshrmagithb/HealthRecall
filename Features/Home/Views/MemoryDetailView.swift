import SwiftUI

struct MemoryDetailView: View {
    let memory: Memory
    @Environment(AppEnvironment.self) private var appEnv
    @Environment(\.dismiss) private var dismiss
    @State private var showDeleteConfirmation = false
    @State private var showShareSheet = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Symptom
                section("Symptom") {
                    row("Body Area", memory.bodyArea.label)
                    row("Sensation", memory.sensation.label)
                    row("Intensity", memory.intensity.label)
                }

                // Energy
                section("Energy") {
                    row("Level", "\(memory.energyLevel) / 5")
                    if !memory.energyNote.isEmpty {
                        row("Note", memory.energyNote)
                    }
                }

                // Sleep
                section("Sleep") {
                    row("Quality", memory.sleepFeeling.label)
                    row("Duration", String(format: "%.1f hours", memory.sleepHours))
                }

                // Medication
                section("Medication") {
                    row("Took Medicine", memory.tookMedicine ? "Yes" : "No")
                    row("Relief", memory.reliefLevel.label)
                    if !memory.sideEffect.isEmpty {
                        row("Side Effect", memory.sideEffect)
                    }
                }

                // Triggers
                if !memory.contextTriggers.isEmpty {
                    section("Triggers") {
                        ForEach(memory.contextTriggers) { trigger in
                            HStack(spacing: 10) {
                                Image(systemName: trigger.icon)
                                    .font(.system(size: 14))
                                    .foregroundStyle(Color(.secondaryLabel))
                                    .frame(width: 20)
                                Text(trigger.label)
                                    .font(.system(size: 16))
                                    .foregroundStyle(Color(.label))
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

                // Mental State
                section("Mental State") {
                    row("State", memory.mentalState.label)
                }

                // Observation
                if !memory.observation.isEmpty {
                    section("Observation") {
                        Text(memory.observation)
                            .font(.system(size: 16))
                            .foregroundStyle(Color(.label))
                            .lineSpacing(4)
                    }
                }

                // Timestamp
                VStack(alignment: .leading, spacing: 4) {
                    Text(memory.formattedDate)
                        .font(.system(size: 13))
                        .foregroundStyle(Color(.tertiaryLabel))
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 40)
            }
        }
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
        .navigationTitle("Health Card")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        showShareSheet = true
                    } label: {
                        Label("Export", systemImage: "square.and.arrow.up")
                    }
                    
                    Button(role: .destructive) {
                        showDeleteConfirmation = true
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(activityItems: [MemoryViewModel().generateSummary(for: [memory])])
        }
        .alert("Delete Health Card?", isPresented: $showDeleteConfirmation) {
            Button("Delete", role: .destructive) {
                appEnv.deleteMemory(id: memory.id)
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to delete this memory? This action cannot be undone.")
        }
    }

    // MARK: - Section

    private func section<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(.tertiaryLabel))
                .padding(.horizontal, 20)
                .padding(.top, 24)

            VStack(alignment: .leading, spacing: 0) {
                content()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemGroupedBackground))
        }
    }

    // MARK: - Row

    private func row(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .font(.system(size: 15))
                .foregroundStyle(Color(.secondaryLabel))

            Spacer()

            Text(value)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Color(.label))
        }
        .padding(.vertical, 6)
    }
}
