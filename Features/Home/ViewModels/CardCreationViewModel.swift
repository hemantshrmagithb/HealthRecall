import SwiftUI

@Observable
final class CardCreationViewModel: @unchecked Sendable {
    // Step tracking
    var currentStep: Int = 0
    let totalSteps = 6

    // Step 1: Feeling
    var selectedMood: MoodType = .neutral

    // Step 2: Intensity + Body
    var selectedIntensity: Intensity = .medium
    var selectedBodyArea: BodyArea = .fullBody

    // Step 3: Energy & Environment
    var selectedEnergyImpact: EnergyImpact? = nil
    var selectedEnvironment: MemoryEnvironment? = nil

    // Step 4: Before / After Feeling
    var beforeFeeling: MoodType? = nil
    var afterFeeling: MoodType? = nil

    // Step 5: Triggers
    var selectedTriggers: Set<Trigger> = []

    // Step 6: Confidence & Note
    var confidence: Double = 0.8
    var note: String = ""
    let maxNoteLength = 60

    // Sticker (auto-assigned based on body area)
    var selectedSticker: StickerType {
        switch selectedBodyArea {
        case .head: return .brain
        case .chest: return .heartbeat
        case .stomach: return .heart
        case .back: return .leaf
        case .legs: return .leaf
        case .fullBody: return .smiley
        }
    }

    // Health tags (auto-derived from triggers)
    var derivedHealthTags: [HealthTag] {
        var tags: Set<HealthTag> = []
        for trigger in selectedTriggers {
            switch trigger {
            case .lateSleep: tags.insert(.sleep)
            case .skippedMeal, .caffeine: tags.insert(.wellness)
            case .screenTime: tags.insert(.focus)
            case .dehydration: tags.insert(.wellness)
            case .overwork: tags.insert(.stress)
            case .weather: tags.insert(.wellness)
            case .exercise: tags.insert(.energy)
            }
        }
        // Also add based on mood
        switch selectedMood {
        case .happy: tags.insert(.happiness)
        case .stressed: tags.insert(.stress)
        case .energetic: tags.insert(.energy)
        case .sad: tags.insert(.wellness)
        case .calm: tags.insert(.focus)
        case .neutral: break
        }
        return Array(tags)
    }

    var isLastStep: Bool {
        currentStep == totalSteps - 1
    }

    var canProceed: Bool {
        true // All steps have defaults, so user can always proceed
    }

    var stepProgress: Double {
        Double(currentStep + 1) / Double(totalSteps)
    }

    func nextStep() {
        guard currentStep < totalSteps - 1 else { return }
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
            currentStep += 1
        }
    }

    func previousStep() {
        guard currentStep > 0 else { return }
        withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
            currentStep -= 1
        }
    }

    func toggleTrigger(_ trigger: Trigger) {
        if selectedTriggers.contains(trigger) {
            selectedTriggers.remove(trigger)
        } else if selectedTriggers.count < 3 {
            selectedTriggers.insert(trigger)
        }
    }

    func clampNote() {
        if note.count > maxNoteLength {
            note = String(note.prefix(maxNoteLength))
        }
        // Remove newlines
        note = note.replacingOccurrences(of: "\n", with: " ")
    }

    func buildMemory() -> Memory {
        Memory(
            mood: selectedMood,
            intensity: selectedIntensity,
            bodyArea: selectedBodyArea,
            triggers: Array(selectedTriggers),
            note: String(note.prefix(maxNoteLength)),
            healthTags: derivedHealthTags,
            sticker: selectedSticker,
            confidence: confidence,
            beforeFeeling: beforeFeeling,
            afterFeeling: afterFeeling,
            energyImpact: selectedEnergyImpact,
            environment: selectedEnvironment
        )
    }

    func reset() {
        currentStep = 0
        selectedMood = .neutral
        selectedIntensity = .medium
        selectedBodyArea = .fullBody
        selectedEnergyImpact = nil
        selectedEnvironment = nil
        beforeFeeling = nil
        afterFeeling = nil
        selectedTriggers = []
        confidence = 0.8
        note = ""
    }
}
