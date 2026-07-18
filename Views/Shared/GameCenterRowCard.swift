import SwiftUI

struct GameCenterRowCard: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    let title: String
    let subtitle: String
    let iconName: String
    let iconGradient: [Color]
    
    var body: some View {
        HStack(spacing: 14) {
            // Icon Square Tile
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(
                        LinearGradient(colors: iconGradient, startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .frame(width: 38, height: 38)
                    .shadow(color: iconGradient.first?.opacity(0.4) ?? .clear, radius: 4)
                
                Image(systemName: iconName)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
            }
            
            // Text Details
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme).opacity(0.5))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(appSettings.cardBackgroundColor(for: colorScheme))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
        )
    }
}
