import SwiftUI

struct PatientProfileView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @Environment(\.dismiss) private var dismiss

    // MARK: - Local Editing State
    @State private var fullName = ""
    @State private var dateOfBirth = Date()
    @State private var gender = ""
    @State private var bloodType = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var address = ""

    // MARK: - Validation State
    @State private var emailError: String?
    @State private var phoneError: String?
    @State private var showSaveAlert = false
    @State private var saveAlertMessage = ""

    @State private var hasLoadedDate = false

    @FocusState private var focusedField: Field?

    private enum Field: Hashable {
        case fullName, email, phone, address
    }

    private let genderOptions = ["Male", "Female", "Other", "Prefer not to say"]
    private let bloodTypeOptions = ["A+", "A−", "B+", "B−", "AB+", "AB−", "O+", "O−", "Unknown"]

    var body: some View {
        Form {
            // MARK: - Personal Information
            Section {
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundStyle(AppColors.primary)
                        .frame(width: 24)
                    TextField("Full Name", text: $fullName)
                        .font(AppTypography.body)
                        .focused($focusedField, equals: .fullName)
                }

                HStack {
                    Image(systemName: "calendar")
                        .foregroundStyle(AppColors.primary)
                        .frame(width: 24)
                    DatePicker(
                        "Date of Birth",
                        selection: $dateOfBirth,
                        in: ...Date(),
                        displayedComponents: .date
                    )
                    .font(AppTypography.body)
                }

                HStack {
                    Image(systemName: "figure.stand")
                        .foregroundStyle(AppColors.primary)
                        .frame(width: 24)
                    Picker("Gender", selection: $gender) {
                        Text("Select").tag("")
                        ForEach(genderOptions, id: \.self) { option in
                            Text(option).tag(option)
                        }
                    }
                    .font(AppTypography.body)
                }
            } header: {
                Text("Personal Information")
            }
            .listRowBackground(AppColors.backgroundSecondary)

            // MARK: - Clinical Details
            Section {
                HStack {
                    Image(systemName: "drop.fill")
                        .foregroundStyle(.red.opacity(0.7))
                        .frame(width: 24)
                    Picker("Blood Type", selection: $bloodType) {
                        Text("Select").tag("")
                        ForEach(bloodTypeOptions, id: \.self) { option in
                            Text(option).tag(option)
                        }
                    }
                    .font(AppTypography.body)
                }
            } header: {
                Text("Clinical Details")
            }
            .listRowBackground(AppColors.backgroundSecondary)

            // MARK: - Contact Information
            Section {
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundStyle(AppColors.primary)
                            .frame(width: 24)
                        TextField("Email Address", text: $email)
                            .font(AppTypography.body)
                            .keyboardType(.emailAddress)
                            .textContentType(.emailAddress)
                            .autocapitalization(.none)
                            .focused($focusedField, equals: .email)
                            .onChange(of: email) { _, _ in
                                validateEmail()
                            }
                    }
                    if let emailError {
                        Text(emailError)
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.error)
                            .padding(.leading, 32)
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Image(systemName: "phone.fill")
                            .foregroundStyle(AppColors.primary)
                            .frame(width: 24)
                        TextField("Phone Number", text: $phone)
                            .font(AppTypography.body)
                            .keyboardType(.phonePad)
                            .textContentType(.telephoneNumber)
                            .focused($focusedField, equals: .phone)
                            .onChange(of: phone) { _, _ in
                                validatePhone()
                            }
                    }
                    if let phoneError {
                        Text(phoneError)
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.error)
                            .padding(.leading, 32)
                    }
                }

                HStack(alignment: .top) {
                    Image(systemName: "location.fill")
                        .foregroundStyle(AppColors.primary)
                        .frame(width: 24)
                        .padding(.top, 2)
                    TextField("Address", text: $address, axis: .vertical)
                        .font(AppTypography.body)
                        .lineLimit(2...4)
                        .textContentType(.fullStreetAddress)
                        .focused($focusedField, equals: .address)
                }
            } header: {
                Text("Contact Information")
            }
            .listRowBackground(AppColors.backgroundSecondary)

            // MARK: - Preview
            if !fullName.isEmpty {
                Section {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(fullName)
                                .font(AppTypography.headline)
                                .foregroundStyle(AppColors.textPrimary)

                            if !appEnv.patientDateOfBirth.isEmpty || dateOfBirth != Date() {
                                Text("Age: \(calculateAge())")
                                    .font(AppTypography.caption)
                                    .foregroundStyle(AppColors.textSecondary)
                            }

                            if !gender.isEmpty {
                                Text(gender)
                                    .font(AppTypography.caption)
                                    .foregroundStyle(AppColors.textTertiary)
                            }
                        }

                        Spacer()

                        if !bloodType.isEmpty {
                            Text(bloodType)
                                .font(AppTypography.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.red.opacity(0.7))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(
                                    Capsule()
                                        .fill(.red.opacity(0.08))
                                )
                        }
                    }
                } header: {
                    Text("Preview")
                }
                .listRowBackground(AppColors.backgroundSecondary)
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppColors.dynamicGroupedBackground.ignoresSafeArea())
        .navigationTitle("Patient Profile")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    attemptSave()
                }
                .disabled(hasValidationErrors)
            }
        }
        .alert("Cannot Save", isPresented: $showSaveAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(saveAlertMessage)
        }

        .onAppear {
            loadFromEnvironment()
        }
    }

    // MARK: - Load from AppEnvironment

    private func loadFromEnvironment() {
        fullName = appEnv.patientName
        gender = appEnv.patientGender
        bloodType = appEnv.patientBloodType
        email = appEnv.patientEmail
        phone = appEnv.patientPhone
        address = appEnv.patientAddress

        if !hasLoadedDate && !appEnv.patientDateOfBirth.isEmpty {
            let formatter = ISO8601DateFormatter()
            if let saved = formatter.date(from: appEnv.patientDateOfBirth) {
                dateOfBirth = saved
            }
            hasLoadedDate = true
        }
    }

    // MARK: - Validation

    private var isEmailValid: Bool {
        guard !email.isEmpty else { return true }
        let pattern = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", pattern)
        return predicate.evaluate(with: email)
    }

    private var isPhoneValid: Bool {
        guard !phone.isEmpty else { return true }
        let digits = phone.filter { $0.isNumber }
        guard digits.count == phone.count else { return false }
        return digits.count >= 7 && digits.count <= 15
    }

    private var hasValidationErrors: Bool {
        (!email.isEmpty && !isEmailValid) || (!phone.isEmpty && !isPhoneValid)
    }

    private func validateEmail() {
        if email.isEmpty {
            emailError = nil
        } else if !isEmailValid {
            emailError = "Enter a valid email address"
        } else {
            emailError = nil
        }
    }

    private func validatePhone() {
        if phone.isEmpty {
            phoneError = nil
        } else if !isPhoneValid {
            phoneError = "Enter a valid phone number"
        } else {
            phoneError = nil
        }
    }

    // MARK: - Save

    private func attemptSave() {
        validateEmail()
        validatePhone()

        var errors: [String] = []
        if !email.isEmpty && !isEmailValid {
            errors.append("• Enter a valid email address")
        }
        if !phone.isEmpty && !isPhoneValid {
            errors.append("• Enter a valid phone number")
        }

        if !errors.isEmpty {
            saveAlertMessage = errors.joined(separator: "\n")
            showSaveAlert = true
            return
        }

        // Commit to AppEnvironment (triggers reactive UI updates everywhere)
        appEnv.patientName = fullName
        appEnv.patientGender = gender
        appEnv.patientBloodType = bloodType
        appEnv.patientEmail = email
        appEnv.patientPhone = phone
        appEnv.patientAddress = address

        let formatter = ISO8601DateFormatter()
        appEnv.patientDateOfBirth = formatter.string(from: dateOfBirth)

        // Persist to UserDefaults
        appEnv.saveProfile()

        focusedField = nil
        dismiss()
    }

    // MARK: - Helpers

    private func calculateAge() -> String {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year], from: dateOfBirth, to: Date())
        if let years = components.year {
            return "\(years) year\(years == 1 ? "" : "s")"
        }
        return "—"
    }
}

#Preview {
    NavigationStack {
        PatientProfileView()
            .environment(AppEnvironment())
    }
}
