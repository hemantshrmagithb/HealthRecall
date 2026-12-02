import SwiftUI

@main
struct HealthMemoryApp: App {
    @State private var appEnvironment = AppEnvironment()
    @AppStorage("isCalmMode") private var isCalmMode = false
    @AppStorage("isDarkMode") private var isDarkMode = false

    var body: some Scene {
        WindowGroup {
            Group {
                if appEnvironment.hasCompletedOnboarding {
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
