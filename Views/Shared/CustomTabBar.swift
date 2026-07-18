import SwiftUI

enum TabItem: String, CaseIterable {
    case home = "Home"
    case stats = "Stats"
    case map = "Map"
    case settings = "Library"
    
    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .stats: return "chart.bar.fill"
        case .map: return "map.fill"
        case .settings: return "square.stack.fill"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: TabItem
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 8) {
                ForEach(TabItem.allCases, id: \.self) { tab in
                    let isSelected = selectedTab == tab
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                            selectedTab = tab
                        }
                    }) {
                        VStack(spacing: 3) {
                            Image(systemName: tab.icon)
                                .font(.system(size: 16, weight: isSelected ? .bold : .medium))
                            
                            Text(tab.rawValue)
                                .font(.system(size: 10, weight: isSelected ? .bold : .medium))
                        }
                        .foregroundColor(isSelected ? .white : Color.gray.opacity(0.8))
                        .padding(.vertical, 8)
                        .padding(.horizontal, 12)
                        .background(
                            ZStack {
                                if isSelected {
                                    Capsule()
                                        .fill(Color.white.opacity(0.18))
                                        .shadow(color: .black.opacity(0.2), radius: 4)
                                }
                            }
                        )
                    }
                }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(.ultraThinMaterial)
            .background(Color.black.opacity(0.6))
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(Color.white.opacity(0.12), lineWidth: 1)
            )
            
            Spacer(minLength: 12)
            
            // Search / Profile Floating Button
            Button(action: {}) {
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .background(Color.black.opacity(0.6))
                        .clipShape(Circle())
                        .frame(width: 46, height: 46)
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.12), lineWidth: 1)
                        )
                    
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 8)
        .shadow(color: .black.opacity(0.4), radius: 16, y: 6)
    }
}
