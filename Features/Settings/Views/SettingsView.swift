import SwiftUI

struct SettingsView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("isHapticEnabled") private var isHapticEnabled = true

    @State private var showingDeleteAlert = false
    @State private var showingExportSheet = false

    var body: some View {
        NavigationStack {
            List {
                // MARK: - Profile Section
                Section {
                    NavigationLink(destination: PatientProfileView()) {
                        HStack(spacing: AppSpacing.md) {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(.secondaryLabel), Color(.tertiaryLabel)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Text(appEnv.patientName.isEmpty ? "A" : String(appEnv.patientName.prefix(1)).uppercased())
                                        .font(.system(size: 20, weight: .medium, design: .rounded))
                                        .foregroundStyle(.white)
                                )

                            VStack(alignment: .leading, spacing: 2) {
                                Text(appEnv.patientName.isEmpty ? "Setup Profile" : appEnv.patientName)
                                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                                    .foregroundStyle(Color(.label))
                                
                                Text("Edit Info")
                                    .font(.system(size: 14))
                                    .foregroundStyle(AppColors.primary)
                            }

                            Spacer()
                        }
                    }
                    .padding(.vertical, 4)
                } header: {
                    Text("Profile")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))

                // MARK: - System Preferences
                Section {
                    Toggle(isOn: $isDarkMode) {
                        Label("Dark Mode", systemImage: "moon.fill")
                            .foregroundStyle(Color(.label))
                    }
                    .tint(AppColors.primary)

                    Toggle(isOn: $isHapticEnabled) {
                        Label("Haptic Feedback", systemImage: "hand.tap.fill")
                            .foregroundStyle(Color(.label))
                    }
                    .tint(AppColors.primary)
                } header: {
                    Text("System Preferences")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))

                // MARK: - Accessibility
                Section {
                    HStack {
                        Label("Large Text", systemImage: "textformat.size")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("System")
                            .foregroundStyle(Color(.tertiaryLabel))
                    }

                    HStack {
                        Label("High Contrast", systemImage: "circle.lefthalf.filled")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("System")
                            .foregroundStyle(Color(.tertiaryLabel))
                    }

                    HStack {
                        Label("Reduce Motion", systemImage: "move.3d")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text("System")
                            .foregroundStyle(Color(.tertiaryLabel))
                    }
                } header: {
                    Text("Accessibility")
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
                            Label("Delete All Memories", systemImage: "trash")
                                .foregroundStyle(Color.red.opacity(0.85))
                            Spacer()
                        }
                    }
                } header: {
                    Text("Data & Privacy")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))

                // MARK: - About
                Section {
                    HStack {
                        Label("Version", systemImage: "info.circle")
                            .foregroundStyle(Color(.label))
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundStyle(Color(.tertiaryLabel))
                    }
                } header: {
                    Text("About")
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))
            }
            .scrollContentBackground(.hidden)
            .background(AppColors.dynamicGroupedBackground.ignoresSafeArea())
            .navigationTitle("Settings")
            .alert("Delete All Memories?", isPresented: $showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    appEnv.memories.removeAll()
                }
            } message: {
                Text("This action cannot be undone and will permanently remove all your logged data.")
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
        ReportGenerator.generateExtensiveReport(for: appEnv)
    }
}
