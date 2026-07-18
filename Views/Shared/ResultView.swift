import SwiftUI

struct ResultView: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    let gameName: String
    let score: Int
    let accentColor: Color
    let onDismiss: () -> Void
    
    var body: some View {
        ZStack {
            appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer()
                
                VStack(spacing: 12) {
                    Text("CHALLENGE COMPLETE")
                        .font(.system(size: 28, weight: .black, design: .rounded))
                        .foregroundColor(accentColor)
                    
                    Text(gameName.uppercased())
                        .font(.headline)
                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                }
                
                VStack(spacing: 8) {
                    Text("Total Points Collected")
                        .font(.subheadline)
                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                    Text("\(score)")
                        .font(.system(size: 72, weight: .bold, design: .monospaced))
                        .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                }
                .padding(40)
                .background(appSettings.cardBackgroundColor(for: colorScheme))
                .cornerRadius(24)
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                )
                
                ShareLink(
                    item: "🏆 I just achieved an awesome score of \(score) points playing \(gameName) (\(appSettings.difficulty.rawValue) mode) on GameHub! Think you can beat me?",
                    preview: SharePreview("My Score Achievement", image: Image(systemName: "gamecontroller.fill"))
                ) {
                    HStack(spacing: 10) {
                        Image(systemName: "square.and.arrow.up")
                        Text("Share Your Score")
                    }
                    .font(.headline).bold()
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(accentColor.opacity(0.85))
                    .cornerRadius(14)
                }
                .padding(.horizontal, 40)
                
                Spacer()
                
                Button(action: onDismiss) {
                    Text("Exit Dashboard")
                        .font(.headline).bold()
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.gray.opacity(0.6))
                        .cornerRadius(14)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 20)
            }
        }
    }
}
