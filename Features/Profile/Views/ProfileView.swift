import SwiftUI

struct ProfileView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var showingDoctorView = false
    @State private var showingPatientProfile = false

    var body: some View {
        NavigationStack {
            List {
                // Profile Header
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
                                .frame(width: 56, height: 56)
                                .overlay(
                                    Text(appEnv.patientName.isEmpty ? "A" : String(appEnv.patientName.prefix(1)).uppercased())
                                        .font(.title2.weight(.medium))
                                        .foregroundStyle(.white)
                                )

                            VStack(alignment: .leading, spacing: 4) {
                                Text(appEnv.patientName.isEmpty ? "Tap to set up profile" : appEnv.patientName)
                                    .font(appEnv.patientName.isEmpty
                                          ? .system(size: 14, weight: .regular)
                                          : .system(size: 17, weight: .semibold))
                                    .foregroundStyle(appEnv.patientName.isEmpty
                                                     ? Color(.tertiaryLabel)
                                                     : Color(.label))
                            }

                            Spacer()
                        }
                    }
                    .padding(.vertical, AppSpacing.sm)
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))

                // Navigation
                Section {
                    Button {
                        showingDoctorView = true
                    } label: {
                        HStack {
                            Image(systemName: "heart.text.clipboard.fill")
                                .foregroundStyle(Color(.secondaryLabel))
                                .font(.system(size: 18))
                                .frame(width: 30)

                            VStack(alignment: .leading) {
                                Text("Health Recall")
                                    .font(.system(size: 16, weight: .regular))
                                    .foregroundStyle(Color(.label))
                                Text("Factual summary for visits")
                                    .font(.system(size: 13, weight: .regular))
                                    .foregroundStyle(Color(.tertiaryLabel))
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(Color(.tertiaryLabel))
                        }
                    }
                }
                .listRowBackground(Color(.secondarySystemGroupedBackground))


            }
            .scrollContentBackground(.hidden)
            .background(AppColors.dynamicBackground.ignoresSafeArea())
            .navigationTitle("Profile")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationDestination(isPresented: $showingDoctorView) {
                DoctorView()
            }
            .navigationDestination(isPresented: $showingPatientProfile) {
                PatientProfileView()
            }
        }
    }
}
