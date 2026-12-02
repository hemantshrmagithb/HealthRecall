import SwiftUI

@Observable
final class MemoryViewModel: @unchecked Sendable {
    var selectedMemory: Memory?
    var searchText: String = ""
    var showingAddMemory: Bool = false
    var selectedMoodFilter: MoodType?

    func filteredMemories(from memories: [Memory]) -> [Memory] {
        var filtered = memories

        if !searchText.isEmpty {
            filtered = filtered.filter { memory in
                memory.summary.localizedCaseInsensitiveContains(searchText) ||
                memory.note.localizedCaseInsensitiveContains(searchText) ||
                memory.bodyArea.label.localizedCaseInsensitiveContains(searchText)
            }
        }

        if let moodFilter = selectedMoodFilter {
            filtered = filtered.filter { $0.mood == moodFilter }
        }

        return filtered
    }
}
