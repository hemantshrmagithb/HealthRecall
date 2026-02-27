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
                            .foregroundStyle(Color(.label))
                    }
                    .tint(AppColors.primary)
                } header: {
                    Text("Appearance")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))

                // MARK: - About
                Section {
                    HStack {
                        Label("Version", systemImage: "info.circle")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("1.0")
                            .foregroundStyle(Color(.tertiaryLabel))
                    }

                    HStack {
                        Label("Developer", systemImage: "person.fill")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("Sharma Hemant Kumar")
                            .foregroundStyle(Color(.tertiaryLabel))
                    }
                } header: {
                    Text("About")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))

                // MARK: - Data & Privacy
                Section {
                    HStack {
                        Label("Total Entries", systemImage: "square.stack.fill")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("\(appEnv.memories.count)")
                            .foregroundStyle(Color(.secondaryLabel))
                    }

                    HStack {
                        Label("Privacy", systemImage: "lock.shield.fill")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("Local Only")
                            .foregroundStyle(Color(.secondaryLabel))
                    }

                    Button {
                        showingExportSheet = true
                    } label: {
                        HStack {
                            Label("Export Health Data", systemImage: "square.and.arrow.up")
                                .foregroundStyle(Color(.label))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(Color(.tertiaryLabel))
                        }
                    }

                    Button {
                        showingDeleteAlert = true
                    } label: {
                        HStack {
                            Label("Delete All Entries", systemImage: "trash")
                                .foregroundStyle(Color.red.opacity(0.78))
                            Spacer()
                        }
                    }
                } header: {
                    Text("Data & Privacy")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))
            }
            .scrollContentBackground(.hidden)
            .background(AppColors.dynamicGroupedBackground.ignoresSafeArea())
            .navigationTitle("Settings")
            .alert("Delete All Entries?", isPresented: $showingDeleteAlert) {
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
                    .foregroundStyle(Color(.secondaryLabel))
                Text("Share Health Data")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color(.label))
                Text("Tap to choose how to share your exported data.")
                    .font(.system(size: 14))
                    .foregroundStyle(Color(.secondaryLabel))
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
            lines.append("\(date)")
            lines.append("  \(memory.title)")
            lines.append("  \(memory.summary)")
            lines.append("")
        }

        lines.append("Total entries: \(appEnv.memories.count)")
        return lines.joined(separator: "\n")
    }
}
