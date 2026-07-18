import SwiftUI

struct TapFrenzyView: View {
    var isDailyChallenge: Bool = false
    @StateObject private var viewModel = TapFrenzyVM()
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var locationService: LocationService
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
            
            if !viewModel.isGameActive && !viewModel.isGameOver {
                VStack(spacing: 24) {
                    Text("TAP FRENZY")
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundColor(.orange)
                    
                    HStack(spacing: 6) {
                        Image(systemName: statsVM.selectedDifficulty.iconName)
                        Text(statsVM.selectedDifficulty.rawValue.uppercased())
                            .font(.system(size: 12, weight: .bold))
                    }
                    .foregroundColor(statsVM.selectedDifficulty.badgeColor)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(statsVM.selectedDifficulty.badgeColor.opacity(0.15))
                    .cornerRadius(12)
                    
                    Text("Speed test! Tap the moving node as fast as possible before the \(String(format: "%.0f", viewModel.totalTime))-second timer hits zero!")
                        .font(.body).foregroundColor(.gray).multilineTextAlignment(.center).padding(.horizontal, 32)
                    
                    Button(action: { viewModel.startGame(difficulty: statsVM.selectedDifficulty) }) {
                        Text("Start Speed Challenge")
                            .font(.headline).bold().foregroundColor(.white).padding().frame(maxWidth: .infinity).background(Color.orange).cornerRadius(14)
                    }
                    .padding(.horizontal, 40)
                }
            } else if viewModel.isGameActive {
                GeometryReader { geo in
                    ZStack {
                        VStack {
                            HStack(spacing: 16) {
                                ScoreBadge(title: "SCORE", value: "\(viewModel.score)", color: .white)
                                ScoreBadge(title: "TIME LEFT", value: String(format: "%.1fs", viewModel.timeRemaining), color: .red)
                            }
                            .padding()
                            Spacer()
                        }
                        
                        Button(action: { viewModel.registerTap() }) {
                            Circle()
                                .fill(Color.orange)
                                .frame(width: max(40, 90 * (viewModel.timeRemaining / viewModel.totalTime)), height: max(40, 90 * (viewModel.timeRemaining / viewModel.totalTime)))
                                .shadow(color: .orange.opacity(0.6), radius: 10)
                                .overlay(Image(systemName: "hand.tap.fill").foregroundColor(.white).font(.title3))
                        }
                        .position(x: geo.size.width * viewModel.targetPositionX, y: geo.size.height * viewModel.targetPositionY)
                        .animation(.spring(response: 0.25, dampingFraction: 0.6), value: viewModel.targetPositionX)
                    }
                }
            } else if viewModel.isGameOver {
                ResultView(gameName: "Tap Frenzy", score: viewModel.score, accentColor: .orange) {
                    let coords = locationService.getCurrentCoordinates()
                    statsVM.appendSession(mode: .tapFrenzy, score: viewModel.score, lat: coords.latitude, lon: coords.longitude, difficulty: statsVM.selectedDifficulty)
                    if isDailyChallenge {
                        DailyChallengeManager.shared.markTodayAsCompleted()
                    }
                    dismiss()
                }
            }
        }
        .navigationBarBackButtonHidden(viewModel.isGameActive)
    }
}
