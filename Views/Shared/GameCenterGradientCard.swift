import SwiftUI

struct GameCenterGradientCard: View {
    let title: String
    let subtitle: String
    let statusText: String
    let buttonText: String
    let iconName: String
    let gradientColors: [Color]
    let action: () -> Void
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 12) {
                    // Avatar Circle Badge
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.25))
                            .frame(width: 48, height: 48)
                            .shadow(color: .black.opacity(0.2), radius: 4)
                        
                        Image(systemName: iconName)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 3) {
                        Text(title)
                            .font(.system(size: 17, weight: .black))
                            .foregroundColor(.white)
                        
                        Text(subtitle)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white.opacity(0.85))
                            .lineLimit(1)
                    }
                    
                    Spacer()
                }
                
                Text(statusText)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white.opacity(0.75))
            }
            .padding(18)
            
            // Capsule Action Button (Play / View / Accept)
            Button(action: action) {
                Text(buttonText)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.25))
                    .clipShape(Capsule())
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.35), lineWidth: 1)
                    )
            }
            .padding(16)
        }
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(colors: gradientColors, startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .cornerRadius(22)
        .shadow(color: gradientColors.first?.opacity(0.35) ?? .clear, radius: 10, y: 5)
    }
}
