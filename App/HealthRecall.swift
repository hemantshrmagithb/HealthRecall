import SwiftUI

@main
struct HealthRecall: App {
    @State private var appEnvironment = AppEnvironment()
    @AppStorage("isCalmMode") private var isCalmMode = false
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage(Constants.launchSkipKey) private var hasLaunchedBefore = false
    @State private var showLoading: Bool

    init() {
        // Only show loading if it's the first launch
        _showLoading = State(initialValue: !UserDefaults.standard.bool(forKey: Constants.launchSkipKey))
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if showLoading {
                    LoadingView {
                        hasLaunchedBefore = true
                        showLoading = false
                    }
                } else if appEnvironment.hasCompletedOnboarding {
                    MainTabView()
                } else {
                    OnboardingView {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            appEnvironment.completeOnboarding()
                        }
                    }
                }
            }
            .environment(appEnvironment)
            .preferredColorScheme(isDarkMode ? .dark : .light)
            .contrast(isCalmMode ? 0.85 : 1.0)
            .saturation(isCalmMode ? 0.85 : 1.0)
        }
    }
}
