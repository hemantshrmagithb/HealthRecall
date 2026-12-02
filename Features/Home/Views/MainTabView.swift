import SwiftUI

struct MainTabView: View {
    @Environment(AppEnvironment.self) private var appEnv
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            
            // 1) Timeline (Home)
            HomeSplitView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)

            // 2) Profile
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
                .tag(1)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)

            // 3) Settings
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
                .toolbarBackground(.visible, for: .tabBar)
                .toolbarBackground(Material.thickMaterial, for: .tabBar)
        }
        .tint(AppColors.primary)
    }
}
