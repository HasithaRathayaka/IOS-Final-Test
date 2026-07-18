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
    @State private var selectedTab: TabItem = .home
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .home:
                    HomeTab()
                case .stats:
                    StatsTab()
                case .map:
                    MapTab()
                case .settings:
                    SettingsTab()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}
