import SwiftUI

struct PatientProfileView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @Environment(\.dismiss) private var dismiss

    // MARK: - Local Editing State
    @State private var fullName = ""
    @FocusState private var focusedField: Bool

    var body: some View {
        Form {
            Section {
                HStack(spacing: AppSpacing.md) {
                    Image(systemName: "person.fill")
                        .foregroundStyle(AppColors.primary)
                        .frame(width: 24)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Full Name")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(AppColors.primary.opacity(0.8))
                        
                        TextField("Enter your name", text: $fullName)
                            .font(AppTypography.body)
                            .focused($focusedField)
                    }
                }
                .padding(.vertical, 4)
            }
            .listRowBackground(AppColors.backgroundSecondary)
        }
        .scrollContentBackground(.hidden)
        .background(AppColors.dynamicGroupedBackground.ignoresSafeArea())
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    attemptSave()
                }
                .fontWeight(.semibold)
                .foregroundStyle(AppColors.primary)
            }
        }
        .onAppear {
            fullName = appEnv.patientName
        }
    }

    // MARK: - Save

    private func attemptSave() {
        HapticManager.shared.buttonTap()
        // Commit to AppEnvironment
        appEnv.patientName = fullName
        
        // Persist to UserDefaults
        appEnv.saveProfile()

        focusedField = false
        dismiss()
    }
}

#Preview {
    NavigationStack {
        PatientProfileView()
            .environment(AppEnvironment())
    }
}
