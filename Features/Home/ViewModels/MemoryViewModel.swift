import SwiftUI

@Observable
final class MemoryViewModel: @unchecked Sendable {
    var searchText: String = ""
    var showingAddMemory: Bool = false
    
    // Selection Mode
    var isSelectionMode: Bool = false
    var selectedIds: Set<UUID> = []
    
    var hasSelection: Bool {
        !selectedIds.isEmpty
    }

    func filteredMemories(from memories: [Memory]) -> [Memory] {
        guard !searchText.isEmpty else { return memories }
        return memories.filter { memory in
            memory.title.localizedCaseInsensitiveContains(searchText) ||
            memory.summary.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    func toggleSelection(for id: UUID) {
        if selectedIds.contains(id) {
            selectedIds.remove(id)
        } else {
            selectedIds.insert(id)
        }
    }
    
    func clearSelection() {
        selectedIds.removeAll()
        isSelectionMode = false
    }
    
    func exportText(for memories: [Memory]) -> String {
        let selectedMemories = memories.filter { selectedIds.contains($0.id) }
        return generateSummary(for: selectedMemories)
    }
    
    func generateSummary(for memories: [Memory]) -> String {
        var summary = "Health Recall Summary\n"
        summary += "Generated on \(Date().formatted(date: .abbreviated, time: .shortened))\n"
        summary += "---------------------------\n\n"
        
        for memory in memories.sorted(by: { $0.date > $1.date }) {
            summary += "ENTRY: \(memory.formattedDate)\n"
            summary += "Symptoms: \(memory.sensation.label) in \(memory.bodyArea.label) (Intensity: \(memory.intensity.label))\n"
            summary += "Energy: \(memory.energyLevel)/5\n"
            if !memory.energyNote.isEmpty { summary += "Energy Note: \(memory.energyNote)\n" }
            summary += "Sleep: \(memory.sleepFeeling.label) (\(String(format: "%.1f", memory.sleepHours)) hours)\n"
            summary += "Medication: \(memory.tookMedicine ? "Yes" : "No") (Relief: \(memory.reliefLevel.label))\n"
            if !memory.sideEffect.isEmpty { summary += "Side Effects: \(memory.sideEffect)\n" }
            if !memory.contextTriggers.isEmpty {
                summary += "Triggers: \(memory.contextTriggers.map { $0.label }.joined(separator: ", "))\n"
            }
            summary += "Mental State: \(memory.mentalState.label)\n"
            if !memory.observation.isEmpty { summary += "Observation: \(memory.observation)\n" }
            summary += "\n"
        }
        
        return summary
    }
}
