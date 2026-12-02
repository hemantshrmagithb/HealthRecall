import SwiftUI

struct SettingsView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @AppStorage("isDarkMode") private var isDarkMode = false

    @State private var showingDeleteAlert = false
    @State private var showingExportSheet = false

    var body: some View {
        NavigationStack {
            List {
                // MARK: - Appearance
                Section {
                    Toggle(isOn: $isDarkMode) {
                        Label("Dark Mode", systemImage: "moon.fill")
                            .foregroundStyle(AppColors.textPrimary)
                    }
                    .tint(AppColors.primary)
                } header: {
                    Text("Appearance")
                }
                .listRowBackground(AppColors.backgroundSecondary)

                // MARK: - About
                Section {
                    HStack {
                        Label("Version", systemImage: "info.circle")
                            .foregroundStyle(AppColors.textPrimary)
                        Spacer()
                        Text("1.0")
                            .foregroundStyle(AppColors.textTertiary)
                    }

                    HStack {
                        Label("Developer", systemImage: "person.fill")
                            .foregroundStyle(AppColors.textPrimary)
                        Spacer()
                        Text("Sharma Hemant Kumar")
                            .foregroundStyle(AppColors.textTertiary)
                    }
                } header: {
                    Text("About")
                }
                .listRowBackground(AppColors.backgroundSecondary)

                // MARK: - Data Management
                Section {
                    // Export Health Data
                    Button {
                        showingExportSheet = true
                    } label: {
                        HStack {
                            Label("Export Health Data", systemImage: "square.and.arrow.up")
                                .foregroundStyle(AppColors.textPrimary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(AppColors.textTertiary)
                        }
                    }

                    // Delete All Memories
                    Button {
                        showingDeleteAlert = true
                    } label: {
                        HStack {
                            Label("Delete All Memories", systemImage: "trash")
                                .foregroundStyle(Color.red.opacity(0.78))
                            Spacer()
                        }
                    }
                } header: {
                    Text("Data Management")
                }
                .listRowBackground(AppColors.backgroundSecondary)
            }
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Settings")
            .alert("Delete All Memories?", isPresented: $showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    appEnv.memories.removeAll()
                }
            } message: {
                Text("This action cannot be undone.")
            }
            .sheet(isPresented: $showingExportSheet) {
                exportSheet
            }
        }
    }

    // MARK: - Export Sheet

    @MainActor
    private var exportSheet: some View {
        let text = generateExportText()
        return ShareLink(item: text) {
            VStack(spacing: 16) {
                Image(systemName: "doc.text")
                    .font(.system(size: 40, weight: .light))
                    .foregroundStyle(AppColors.primary)
                Text("Share Health Data")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(AppColors.textPrimary)
                Text("Tap to choose how to share your exported data.")
                    .font(.system(size: 14))
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(32)
            .presentationDetents([.medium])
        }
    }

    private func generateExportText() -> String {
        guard !appEnv.memories.isEmpty else {
            return "Health Recall — No data recorded yet."
        }

        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short

        var lines: [String] = ["Health Recall — Exported Data", ""]

        for memory in appEnv.memories {
            let date = formatter.string(from: memory.date)
            let mood = memory.mood.label
            let intensity = memory.intensity.label
            let body = memory.bodyArea.label
            let note = memory.note.isEmpty ? "—" : memory.note

            lines.append("\(date)")
            lines.append("  Mood: \(mood)")
            lines.append("  Intensity: \(intensity)")
            lines.append("  Body Area: \(body)")
            lines.append("  Note: \(note)")
            lines.append("")
        }

        lines.append("Total entries: \(appEnv.memories.count)")
        return lines.joined(separator: "\n")
    }
}
