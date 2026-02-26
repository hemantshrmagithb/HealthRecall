import SwiftUI

@Observable
final class CardCreationViewModel: @unchecked Sendable {
    var currentStep: Int = 0
    let totalSteps = 7

    // 1. Symptom
    var symptomBodyArea: BodyArea = .fullBody
    var symptomSensation: Sensation = .discomfort
    var symptomIntensity: Intensity = .medium

    // 2. Energy
    var energyLevel: Int = 3
    var energyNote: String = ""

    // 3. Sleep
    var sleepFeeling: SleepFeeling = .rested
    var sleepHours: Double = 7.0

    // 4. Medication
    var tookMedicine: Bool = false
    var reliefLevel: ReliefLevel = .none
    var sideEffect: String = ""

    // 5. Triggers
    var selectedTriggers: Set<ContextTrigger> = []

    // 6. Mental State
    var mentalState: MentalState = .neutral

    // 7. Observation
    var observation: String = ""

    let maxNoteLength = 60

    var isLastStep: Bool { currentStep == totalSteps - 1 }

    var stepProgress: CGFloat {
        CGFloat(currentStep + 1) / CGFloat(totalSteps)
    }

    var currentStepTitle: String {
        switch currentStep {
        case 0: return "Symptom"
        case 1: return "Energy"
        case 2: return "Sleep"
        case 3: return "Medication"
        case 4: return "Triggers"
        case 5: return "Mental State"
        case 6: return "Observation"
        default: return ""
        }
    }

    func nextStep() {
        guard currentStep < totalSteps - 1 else { return }
        currentStep += 1
    }

    func toggleTrigger(_ trigger: ContextTrigger) {
        if selectedTriggers.contains(trigger) {
            selectedTriggers.remove(trigger)
        } else if selectedTriggers.count < 3 {
            selectedTriggers.insert(trigger)
        }
    }

    func clampText(_ text: inout String) {
        if text.count > maxNoteLength {
            text = String(text.prefix(maxNoteLength))
        }
        text = text.replacingOccurrences(of: "\n", with: " ")
    }

    func buildMemory() -> Memory {
        var note = energyNote
        clampText(&note)
        var side = sideEffect
        clampText(&side)
        var obs = observation
        clampText(&obs)

        return Memory(
            bodyArea: symptomBodyArea,
            sensation: symptomSensation,
            intensity: symptomIntensity,
            energyLevel: energyLevel,
            energyNote: note,
            sleepFeeling: sleepFeeling,
            sleepHours: sleepHours,
            tookMedicine: tookMedicine,
            reliefLevel: reliefLevel,
            sideEffect: side,
            contextTriggers: Array(selectedTriggers),
            mentalState: mentalState,
            observation: obs
        )
    }
}
