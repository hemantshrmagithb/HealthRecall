import SwiftUI

struct MainTabView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {

            // 1) Home
            HomeSplitView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)

            // 2) Reflection
            ReflectionView()
                .tabItem {
                    Label("Reflection", systemImage: "sparkles")
                }
                .tag(1)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)

            // 3) Profile → HealthRecall (direct)
            NavigationStack {
                DoctorView()
            }
                .tabItem {
                    Label("Doctor view", systemImage: "clipboard")
                }
                .tag(2)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)

            // 4) Settings
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(3)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)
        }
        .tint(AppColors.primary)
        .onChange(of: selectedTab) { _, _ in
            HapticManager.shared.tabSelection()
        }
    }
}
