import SwiftUI

@main
struct GameHubApp: App {
    @StateObject private var statsViewModel = StatsVM()
    @StateObject private var locationService = LocationService()
    @StateObject private var notificationService = NotificationService()
    @StateObject private var appSettings = AppSettings()
    @StateObject private var dailyManager = DailyChallengeManager.shared
    
    var body: some Scene {
        WindowGroup {
            MainContainerView()
                .environmentObject(statsViewModel)
                .environmentObject(locationService)
                .environmentObject(notificationService)
                .environmentObject(appSettings)
                .environmentObject(dailyManager)
                .preferredColorScheme(appSettings.theme.colorScheme)
        }
    }
}

struct MainContainerView: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        TabView {
            HomeTab()
                .tabItem { Label("Home", systemImage: "gamecontroller.fill") }
            
            StatsTab()
                .tabItem { Label("Stats", systemImage: "chart.bar.fill") }
            
            MapTab()
                .tabItem { Label("Map", systemImage: "map.fill") }
            
            SettingsTab()
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
        .tint(.purple)
        .onAppear {
            updateTabAppearance()
        }
        .onChange(of: appSettings.themeRaw) { _ in
            updateTabAppearance()
        }
    }
    
    private func updateTabAppearance() {
        let isDark = appSettings.theme == .dark || (appSettings.theme == .system && colorScheme == .dark)
        UITabBar.appearance().unselectedItemTintColor = isDark ? UIColor.gray : UIColor.systemGray
        UITabBar.appearance().backgroundColor = isDark ? UIColor(red: 0.10, green: 0.12, blue: 0.20, alpha: 1.0) : UIColor(red: 0.96, green: 0.96, blue: 0.98, alpha: 1.0)
    }
}
