import SwiftUI

struct ResultView: View {
    let gameName: String
    let score: Int
    let accentColor: Color
    let onDismiss: () -> Void
    
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer()
                
                VStack(spacing: 12) {
                    Text("CHALLENGE COMPLETE")
                        .font(.system(size: 28, weight: .black, design: .rounded))
                        .foregroundColor(accentColor)
                    
                    Text(gameName.uppercased())
                        .font(.headline)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 8) {
                    Text("Total Points Collected")
                        .font(.subheadline).foregroundColor(.gray)
                    Text("\(score)")
                        .font(.system(size: 72, weight: .bold, design: .monospaced))
                        .foregroundColor(.white)
                }
                .padding(40)
                .background(Color(red: 0.12, green: 0.14, blue: 0.18))
                .cornerRadius(24)
                
                ShareLink(
                    item: "🏆 I just achieved an awesome high score of \(score) points playing \(gameName) on Arcade Dash! Think you can beat me? Download the app now!",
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
                    .background(accentColor.opacity(0.8))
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
                        .background(Color(red: 0.22, green: 0.25, blue: 0.3))
                        .cornerRadius(14)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 20)
            }
        }
    }
}
