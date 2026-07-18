import SwiftUI

struct TapFrenzyView: View {
    var isDailyChallenge: Bool = false
    var challengeTargetScore: Int = 0
    var challengeBonusPoints: Int = 0
    
    @StateObject private var viewModel = TapFrenzyVM()
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var locationService: LocationService
    @EnvironmentObject var appSettings: AppSettings
    @EnvironmentObject var dailyManager: DailyChallengeManager
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            if !viewModel.isGameActive && !viewModel.isGameOver {
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Text(isDailyChallenge ? "DAILY: TAP FRENZY" : "TAP FRENZY")
                            .font(.system(size: 32, weight: .black, design: .rounded))
                            .foregroundColor(.orange)
                        
                        HStack(spacing: 6) {
                            Image(systemName: appSettings.difficulty.icon)
                            Text("Difficulty: \(appSettings.difficulty.rawValue)")
                                .fontWeight(.bold)
                        }
                        .font(.system(size: 13))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(appSettings.difficulty.color.opacity(0.15))
                        .foregroundColor(appSettings.difficulty.color)
                        .cornerRadius(8)
                    }
                    
                    if isDailyChallenge {
                        VStack(spacing: 6) {
                            Text("Objective: Score \(challengeTargetScore)+ Points")
                                .font(.headline)
                                .foregroundColor(.orange)
                            Text("Bonus Reward: +\(challengeBonusPoints) PTS")
                                .font(.subheadline)
                                .foregroundColor(.green)
                        }
                        .padding()
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(14)
                    } else {
                        Text("Speed test! Tap the moving node as fast as possible before the \(Int(appSettings.difficulty.tapFrenzyDuration))-second timer hits zero!")
                            .font(.body)
                            .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                    }
                    
                    Button(action: {
                        viewModel.startGame(difficulty: appSettings.difficulty)
                    }) {
                        Text(isDailyChallenge ? "Start Daily Challenge" : "Start Speed Challenge")
                            .font(.headline)
                            .bold()
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.orange)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal, 40)
                }
            } else if viewModel.isGameActive {
                GeometryReader { geo in
                    ZStack {
                        VStack {
                            HStack(spacing: 12) {
                                ScoreBadge(title: "SCORE", value: "\(viewModel.score)", color: .white)
                                ScoreBadge(title: "MODE", value: appSettings.difficulty.rawValue, color: appSettings.difficulty.color)
                                ScoreBadge(title: "TIME LEFT", value: String(format: "%.1fs", viewModel.timeRemaining), color: .red)
                            }
                            .padding()
                            Spacer()
                        }
                        
                        let ratio = max(0.1, viewModel.timeRemaining / viewModel.initialDuration)
                        
                        Button(action: { viewModel.registerTap() }) {
                            Circle()
                                .fill(Color.orange)
                                .frame(width: max(40, 90 * ratio), height: max(40, 90 * ratio))
                                .shadow(color: .orange.opacity(0.6), radius: 10)
                                .overlay(Image(systemName: "hand.tap.fill").foregroundColor(.white).font(.title3))
                        }
                        .position(x: geo.size.width * viewModel.targetPositionX, y: geo.size.height * viewModel.targetPositionY)
                        .animation(.spring(response: 0.25, dampingFraction: 0.6), value: viewModel.targetPositionX)
                    }
                }
            } else if viewModel.isGameOver {
                let finalScore = (isDailyChallenge && viewModel.score >= challengeTargetScore) ? (viewModel.score + challengeBonusPoints) : viewModel.score
                
                ResultView(gameName: "Tap Frenzy", score: finalScore, accentColor: .orange) {
                    if isDailyChallenge && viewModel.score >= challengeTargetScore {
                        dailyManager.markTodayCompleted()
                    }
                    let coords = locationService.getCurrentCoordinates()
                    statsVM.appendSession(mode: .tapFrenzy, score: finalScore, lat: coords.latitude, lon: coords.longitude)
                    dismiss()
                }
            }
        }
        .navigationBarBackButtonHidden(viewModel.isGameActive)
    }
}
