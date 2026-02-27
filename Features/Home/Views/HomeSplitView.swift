import SwiftUI

struct HomeSplitView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var viewModel = MemoryViewModel()
    
    // UI State for Actions
    @State private var showDeleteConfirmation = false
    @State private var shareText: String?
    @State private var showShareSheet = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                listContent
                
                if !viewModel.isSelectionMode {
                    floatingAddButton
                }
            }
            .navigationTitle(viewModel.isSelectionMode ? "" : Constants.appName)
            .navigationBarTitleDisplayMode(viewModel.isSelectionMode ? .inline : .large)
            .toolbar {
                if viewModel.isSelectionMode {
                    ToolbarItem(placement: .topBarLeading) {
                        HStack(spacing: 20) {
                            Button {
                                shareText = viewModel.exportText(for: appEnv.memories)
                                showShareSheet = true
                            } label: {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.system(size: 17))
                            }
                            
                            Button(role: .destructive) {
                                showDeleteConfirmation = true
                            } label: {
                                Image(systemName: "trash")
                                    .font(.system(size: 17))
                                    .foregroundStyle(.red)
                            }
                        }
                    }
                    
                    ToolbarItem(placement: .principal) {
                        Text("\(viewModel.selectedIds.count) Selected")
                            .font(.system(size: 17, weight: .semibold))
                    }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Cancel") {
                            withAnimation { viewModel.clearSelection() }
                        }
                    }
                } else {
                    ToolbarItem(placement: .topBarTrailing) {
                        Menu {
                            Button {
                                withAnimation { viewModel.isSelectionMode = true }
                            } label: {
                                Label("Select Notes", systemImage: "checkmark.circle")
                            }
                        } label: {
                            Image(systemName: "ellipsis.circle")
                                .font(.system(size: 18))
                        }
                    }
                }
            }
            .sheet(isPresented: $viewModel.showingAddMemory) {
                CardCreationView { memory in
                    appEnv.addMemory(memory)
                }
            }
            .sheet(isPresented: $showShareSheet) {
                if let text = shareText {
                    ShareSheet(activityItems: [text])
                }
            }
            .alert("Delete Notes?", isPresented: $showDeleteConfirmation) {
                Button("Delete", role: .destructive) {
                    deleteSelected()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to delete these \(viewModel.selectedIds.count) notes? This action cannot be undone.")
            }
        }
    }

    // MARK: - List Content

    private var listContent: some View {
        Group {
            if appEnv.memories.isEmpty {
                emptyView
            } else {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(viewModel.filteredMemories(from: appEnv.memories)) { memory in
                            if viewModel.isSelectionMode {
                                HealthCardRow(
                                    memory: memory,
                                    isSelected: viewModel.selectedIds.contains(memory.id),
                                    isSelectionMode: true
                                )
                                .onTapGesture {
                                    withAnimation(.spring(response: 0.25, dampingFraction: 0.7)) {
                                        viewModel.toggleSelection(for: memory.id)
                                    }
                                }
                            } else {
                                NavigationLink(value: memory.id) {
                                    HealthCardRow(memory: memory)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
                .navigationDestination(for: UUID.self) { id in
                    if let memory = appEnv.memories.first(where: { $0.id == id }) {
                        MemoryDetailView(memory: memory)
                    }
                }
            }
        }
        .background(AppColors.dynamicGroupedBackground.ignoresSafeArea())
    }

    // MARK: - Actions
    
    private func deleteSelected() {
        withAnimation {
            for id in viewModel.selectedIds {
                appEnv.deleteMemory(id: id)
            }
            viewModel.clearSelection()
        }
    }

    // MARK: - Empty View

    private var emptyView: some View {
        VStack(spacing: 16) {
            Image(systemName: "square.text.square.fill")
                .font(.system(size: 48, weight: .light))
                .foregroundStyle(Color(.tertiaryLabel))

            Text("No Health Cards")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(Color(.secondaryLabel))

            Text("Tap + to log your first\nhealth memory card.")
                .font(.system(size: 15))
                .foregroundStyle(Color(.tertiaryLabel))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Floating Action Button

    private var floatingAddButton: some View {
        Button {
            viewModel.showingAddMemory = true
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 24, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 60, height: 60)
                .background(
                    Circle()
                        .fill(AppColors.primary)
                        .shadow(color: .black.opacity(0.18), radius: 8, x: 0, y: 4)
                )
        }
        .padding(.trailing, 20)
        .padding(.bottom, 24)
        .buttonStyle(.plain)
    }
}
