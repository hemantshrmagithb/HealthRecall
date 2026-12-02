import SwiftUI

struct ProfileView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var showingDoctorView = false
    @State private var showingPatientProfile = false

    var body: some View {
        NavigationStack {
            List {
                // Profile Header — taps to Patient Profile
                Section {
                    NavigationLink(destination:PatientProfileView() ) {

                        HStack(spacing: AppSpacing.md) {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [AppColors.primary, AppColors.primary.opacity(0.6)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 60, height: 60)
                                .overlay(
                                    Text(appEnv.patientName.isEmpty ? "A" : String(appEnv.patientName.prefix(1)).uppercased())
                                        .font(.title2.weight(.medium))
                                        .foregroundStyle(.white)
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(appEnv.patientName.isEmpty ? "Tap to set up profile" : appEnv.patientName)
                                    .font(appEnv.patientName.isEmpty ? AppTypography.caption : AppTypography.headline)
                                    .foregroundStyle(appEnv.patientName.isEmpty ? AppColors.textTertiary : AppColors.textPrimary)
                            }

                            Spacer()

//                            Image(systemName: "chevron.right")
//                                .font(.caption.weight(.semibold))
//                                .foregroundStyle(AppColors.textTertiary)
                        }
                    }
                    .padding(.vertical, AppSpacing.sm)
                }
                .listRowBackground(AppColors.backgroundSecondary)

                // Navigation Section
                Section {
                    // Health Profile
//                    Button {
//                        showingPatientProfile = true
//                    } label: {
//                        HStack {
//                            Image(systemName: "person.text.rectangle.fill")
//                                .foregroundStyle(AppColors.primary)
//                                .font(.system(size: 18))
//                                .frame(width: 30)
//                            
//                            VStack(alignment: .leading) {
//                                Text("Health Profile")
//                                    .font(AppTypography.body)
//                                    .foregroundStyle(AppColors.textPrimary)
//                                Text("Personal & clinical details")
//                                    .font(AppTypography.caption)
//                                    .foregroundStyle(AppColors.textTertiary)
//                            }
//                            Spacer()
//                            Image(systemName: "chevron.right")
//                                .font(.caption.weight(.semibold))
//                                .foregroundStyle(AppColors.textTertiary)
//                        }
//                    }

                    // Health Recall (Doctor View)
                    // sample
                    Button {
                        showingDoctorView = true
                    } label: {
                        HStack {
                            Image(systemName: "heart.text.clipboard.fill")
                                .foregroundStyle(AppColors.primary)
                                .font(.system(size: 18))
                                .frame(width: 30)
                            
                            VStack(alignment: .leading) {
                                Text("Health Recall (Doctor View)")
                                    .font(AppTypography.body)
                                    .foregroundStyle(AppColors.textPrimary)
                                Text("Factual summary for medical visits")
                                    .font(AppTypography.caption)
                                    .foregroundStyle(AppColors.textTertiary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(AppColors.textTertiary)
                        }
                    }
                }
                .listRowBackground(AppColors.backgroundSecondary)

                // Stats
                Section {
                    HStack {
                        Image(systemName: "chart.bar.fill")
                            .foregroundStyle(Color(hue: 0.1, saturation: 0.8, brightness: 0.9))
                            .frame(width: 30)
                        Text("Memory Statistics")
                            .foregroundStyle(AppColors.textPrimary)
                        Spacer()
                        Text("\(appEnv.memories.count) entries")
                            .foregroundStyle(AppColors.textSecondary)
                    }
                    HStack {
                        Image(systemName: "lock.shield.fill")
                            .foregroundStyle(.green)
                            .frame(width: 30)
                        Text("Privacy Lock")
                            .foregroundStyle(AppColors.textPrimary)
                        Spacer()
                        Text("Enabled")
                            .foregroundStyle(AppColors.textSecondary)
                    }
                } header: {
                    Text("Details")
                }
                .listRowBackground(AppColors.backgroundSecondary)
            }
            .scrollContentBackground(.hidden)
            .background(Color(.systemBackground).ignoresSafeArea())
            .navigationTitle("Profile")
            .navigationDestination(isPresented: $showingDoctorView) {
                DoctorView()
            }
            .navigationDestination(isPresented: $showingPatientProfile) {
                PatientProfileView()
            }
        }
    }
}
