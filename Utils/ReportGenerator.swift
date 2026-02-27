import Foundation

struct ReportGenerator {
    static func generateExtensiveReport(for appEnv: AppEnvironment) -> String {
        var report = ""
        let now = Date()
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .short
        
        // 1. Header
        report += "========================================\n"
        report += "      HEALTH RECALL — HEALTH REPORT     \n"
        report += "========================================\n"
        report += "Generated on: \(formatter.string(from: now))\n"
        report += "App Version: \(Constants.appVersion)\n\n"
        
        // 2. Patient Profile
        report += "--- PATIENT PROFILE ---\n"
        report += "Full Name: \(appEnv.patientName.isEmpty ? "Not provided" : appEnv.patientName)\n"
        report += "Date of Birth: \(appEnv.patientDateOfBirth.isEmpty ? "Not provided" : appEnv.patientDateOfBirth)\n"
        report += "Gender: \(appEnv.patientGender.isEmpty ? "Not provided" : appEnv.patientGender)\n"
        report += "Blood Type: \(appEnv.patientBloodType.isEmpty ? "Not provided" : appEnv.patientBloodType)\n"
        report += "Email: \(appEnv.patientEmail.isEmpty ? "Not provided" : appEnv.patientEmail)\n"
        report += "Phone: \(appEnv.patientPhone.isEmpty ? "Not provided" : appEnv.patientPhone)\n"
        report += "Address: \(appEnv.patientAddress.isEmpty ? "Not provided" : appEnv.patientAddress)\n\n"
        
        guard !appEnv.memories.isEmpty else {
            report += "No health cards recorded yet.\n"
            return report
        }
        
        // 3. Stats Summary
        report += "--- SUMMARY STATISTICS ---\n"
        report += "Total Health Cards: \(appEnv.memories.count)\n"
        
        if let firstDate = appEnv.memories.last?.date, let lastDate = appEnv.memories.first?.date {
            report += "Data Range: \(formatter.string(from: firstDate)) to \(formatter.string(from: lastDate))\n"
        }
        
        let bodyAreas = Dictionary(grouping: appEnv.memories, by: { $0.bodyArea })
            .sorted { $0.value.count > $1.value.count }
        if let topArea = bodyAreas.first {
            report += "Most Frequent Body Area: \(topArea.key.label) (\(topArea.value.count) entries)\n"
        }
        
        let triggers = appEnv.memories.flatMap(\.contextTriggers)
        let triggerCounts = Dictionary(grouping: triggers, by: { $0 })
            .sorted { $0.value.count > $1.value.count }
        if let topTrigger = triggerCounts.first {
            report += "Common Trigger: \(topTrigger.key.label) (\(topTrigger.value.count) occurrences)\n"
        }
        report += "\n"
        
        // 4. Detailed History
        report += "--- DETAILED HEALTH LOG ---\n"
        report += "---------------------------\n\n"
        
        let logFormatter = DateFormatter()
        logFormatter.dateStyle = .medium
        logFormatter.timeStyle = .short
        
        for memory in appEnv.memories {
            report += "[ \(logFormatter.string(from: memory.date)) ]\n"
            report += "TITLE: \(memory.title)\n"
            report += "SUMMARY: \(memory.summary)\n"
            report += "SYMPTOM: \(memory.sensation.label) in \(memory.bodyArea.label) (Intensity: \(Int(memory.intensity.value * 10))/10)\n"
            report += "ENERGY: Level \(memory.energyLevel)/5 \(memory.energyNote.isEmpty ? "" : "- \(memory.energyNote)")\n"
            report += "SLEEP: \(memory.sleepFeeling.label) (\(memory.sleepHours) hours)\n"
            report += "MEDICATION: \(memory.tookMedicine ? "Yes" : "No")"
            if memory.tookMedicine {
                report += " (Relief: \(memory.reliefLevel.label))"
                if !memory.sideEffect.isEmpty {
                    report += "\nSIDE EFFECTS: \(memory.sideEffect)"
                }
            }
            report += "\n"
            
            if !memory.contextTriggers.isEmpty {
                report += "TRIGGERS: \(memory.contextTriggers.map(\.label).joined(separator: ", "))\n"
            }
            
            report += "MENTAL STATE: \(memory.mentalState.label)\n"
            
            if !memory.observation.isEmpty {
                report += "OBSERVATION: \(memory.observation)\n"
            }
            
            report += "\n"
        }
        
        report += "--- END OF REPORT ---\n"
        return report
    }
}
