import SwiftUI

@Observable
final class MemoryViewModel: @unchecked Sendable {
    var searchText: String = ""
    var showingAddMemory: Bool = false

    func filteredMemories(from memories: [Memory]) -> [Memory] {
        guard !searchText.isEmpty else { return memories }
        return memories.filter { memory in
            memory.title.localizedCaseInsensitiveContains(searchText) ||
            memory.summary.localizedCaseInsensitiveContains(searchText)
        }
    }
}
