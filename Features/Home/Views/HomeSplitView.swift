import SwiftUI

struct HomeSplitView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var viewModel = MemoryViewModel()

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                listContent

                floatingAddButton
            }
            .navigationTitle(Constants.appName)
            .sheet(isPresented: $viewModel.showingAddMemory) {
                CardCreationView { memory in
                    appEnv.addMemory(memory)
                }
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
                            NavigationLink(value: memory.id) {
                                HealthCardRow(memory: memory)
                            }
                            .buttonStyle(.plain)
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
