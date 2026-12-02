import SwiftUI

struct HomeSplitView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var viewModel = MemoryViewModel()
    @State private var columnVisibility = NavigationSplitViewVisibility.all

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            NavigationSplitView(columnVisibility: $columnVisibility) {
                sidebarContent
                    .navigationTitle(Constants.appName)
            } detail: {
                // Detail pane
                if let memory = viewModel.selectedMemory {
                    MemoryDetailView(memory: memory)
                } else {
                    EmptyDetailView()
                }
            }
            
            // Floating Action Button
            floatingAddButton
        }
        .sheet(isPresented: $viewModel.showingAddMemory) {
            CardCreationView { memory in
                appEnv.addMemory(memory)
                viewModel.selectedMemory = appEnv.memories.first
            }
        }
    }

    // MARK: - Sidebar Content

    private var sidebarContent: some View {
        VStack(spacing: 0) {
            // Mood filter
            moodFilterBar
                .padding(.horizontal, AppSpacing.md)
                .padding(.vertical, AppSpacing.sm)

            // Memory list
            MemoryListView(
                memories: viewModel.filteredMemories(from: appEnv.memories),
                selectedMemory: $viewModel.selectedMemory
            )
        }
    }

    // MARK: - Mood Filter

    private var moodFilterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: AppSpacing.sm) {
                FilterChip(
                    label: "All",
                    isSelected: viewModel.selectedMoodFilter == nil,
                    color: AppColors.primary
                ) {
                    withAnimation { viewModel.selectedMoodFilter = nil }
                }

                ForEach(MoodType.allCases) { mood in
                    FilterChip(
                        label: mood.label,
                        isSelected: viewModel.selectedMoodFilter == mood,
                        color: mood.color
                    ) {
                        withAnimation {
                            viewModel.selectedMoodFilter = viewModel.selectedMoodFilter == mood ? nil : mood
                        }
                    }
                }
            }
        }
    }

    // MARK: - Floating Action Button

    private var floatingAddButton: some View {
        Button {
            viewModel.showingAddMemory = true
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 26, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 64, height: 64)
                .background(
                    Circle()
                        .fill(AppColors.primary)
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 6)
                )
        }
        .padding(.trailing, AppSpacing.screenPadding)
        .padding(.bottom, AppSpacing.xl) // Raises button appropriately above bottom safe area/tab bar
        .buttonStyle(.plain) // Maintain standard swiftui interaction styling locally
    }
}

// MARK: - Supporting Components

struct StatBadge: View {
    let icon: String
    let value: String
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 2) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundStyle(color)
                Text(value)
                    .font(AppTypography.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(AppColors.textPrimary)
            }
            Text(label)
                .font(AppTypography.caption2)
                .foregroundStyle(AppColors.textTertiary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct FilterChip: View {
    let label: String
    let isSelected: Bool
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(AppTypography.caption)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundStyle(isSelected ? .white : AppColors.textSecondary)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(isSelected ? color : color.opacity(0.1))
                )
        }
        .buttonStyle(.plain)
    }
}
