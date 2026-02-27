import SwiftUI

@Observable
final class AppEnvironment: @unchecked Sendable {
    var memories: [Memory] = []
    var hasCompletedOnboarding: Bool = false

    // MARK: - Patient Profile
    var patientName: String = ""
    var patientDateOfBirth: String = ""
    var patientGender: String = ""
    var patientBloodType: String = ""
    var patientEmail: String = ""
    var patientPhone: String = ""
    var patientAddress: String = ""

    private let defaults = UserDefaults.standard
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init() {
        loadAll()
    }

    // MARK: - Patient Profile Persistence

    func saveProfile() {
        defaults.set(patientName, forKey: "patient_fullName")
        defaults.set(patientDateOfBirth, forKey: "patient_dateOfBirth")
        defaults.set(patientGender, forKey: "patient_gender")
        defaults.set(patientBloodType, forKey: "patient_bloodType")
        defaults.set(patientEmail, forKey: "patient_email")
        defaults.set(patientPhone, forKey: "patient_phone")
        defaults.set(patientAddress, forKey: "patient_address")
    }

    private func loadProfile() {
        patientName = defaults.string(forKey: "patient_fullName") ?? ""
        patientDateOfBirth = defaults.string(forKey: "patient_dateOfBirth") ?? ""
        patientGender = defaults.string(forKey: "patient_gender") ?? ""
        patientBloodType = defaults.string(forKey: "patient_bloodType") ?? ""
        patientEmail = defaults.string(forKey: "patient_email") ?? ""
        patientPhone = defaults.string(forKey: "patient_phone") ?? ""
        patientAddress = defaults.string(forKey: "patient_address") ?? ""
    }

    // MARK: - Memory Management

    func addMemory(_ memory: Memory) {
        memories.insert(memory, at: 0)
        saveAll()
    }

    func deleteMemory(_ memory: Memory) {
        deleteMemory(id: memory.id)
    }

    func deleteMemory(id: UUID) {
        memories.removeAll { $0.id == id }
        saveAll()
    }

    // MARK: - Onboarding

    func completeOnboarding() {
        hasCompletedOnboarding = true
        defaults.set(true, forKey: Constants.onboardingCompleteKey)
    }

    // MARK: - Persistence

    private func saveAll() {
        if let memoriesData = try? encoder.encode(memories) {
            defaults.set(memoriesData, forKey: Constants.memoriesKey)
        }
    }

    private func loadAll() {
        hasCompletedOnboarding = defaults.bool(forKey: Constants.onboardingCompleteKey)

        if let memoriesData = defaults.data(forKey: Constants.memoriesKey),
           let decoded = try? decoder.decode([Memory].self, from: memoriesData) {
            memories = decoded
        }

        loadProfile()
    }
}
