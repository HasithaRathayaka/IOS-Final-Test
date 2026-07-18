import SwiftUI

@main
struct PlayHubApp: App {
    @StateObject private var statsViewModel = StatsVM()
    @StateObject private var locationService = LocationService()
    @StateObject private var notificationService = NotificationService()
    @StateObject private var dailyChallengeManager = DailyChallengeManager.shared
    
    init() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            MainContainerView()
                .environmentObject(statsViewModel)
                .environmentObject(locationService)
                .environmentObject(notificationService)
                .environmentObject(dailyChallengeManager)
        }
    }
}

struct MainContainerView: View {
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
            UITabBar.appearance().unselectedItemTintColor = UIColor.gray
            UITabBar.appearance().backgroundColor = UIColor(red: 0.13, green: 0.15, blue: 0.19, alpha: 1.0)
        }
    }
}
