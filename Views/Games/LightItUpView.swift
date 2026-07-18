import SwiftUI

struct LightItUpView: View {
    var isDailyChallenge: Bool = false
    @StateObject private var viewModel = LightItUpVM()
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var locationService: LocationService
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
            
            if !viewModel.isGameActive && !viewModel.isGameOver {
                VStack(spacing: 24) {
                    Text("LIGHT IT UP")
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundColor(.blue)
                    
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
                    
                    Text("Tap the illuminated shapes before they clear out! Speed increases per level segment.")
                        .font(.body).foregroundColor(.gray).multilineTextAlignment(.center).padding(.horizontal, 32)
                    
                    Button(action: { viewModel.initializeGame(difficulty: statsVM.selectedDifficulty) }) {
                        Text("Start Speed Challenge")
                            .font(.headline).bold().foregroundColor(.white).padding().frame(maxWidth: .infinity).background(Color.blue).cornerRadius(14)
                    }
                    .padding(.horizontal, 40)
                }
            } else if viewModel.isGameActive {
                VStack(spacing: 20) {
                    HStack(spacing: 12) {
                        ScoreBadge(title: "SCORE", value: "\(viewModel.score)", color: .white)
                        ScoreBadge(title: "LEVEL", value: "\(viewModel.configurations[viewModel.currentLevelIndex].levelNumber)", color: .blue)
                        ScoreBadge(title: "TIME LEFT", value: String(format: "%.1fs", viewModel.timeRemaining), color: .red)
                    }
                    .padding()
                    
                    Spacer()
                    
                    let items = Array(repeating: GridItem(.flexible(), spacing: 16), count: 3)
                    
                    LazyVGrid(columns: items, spacing: 16) {
                        ForEach(viewModel.gridCards) { card in
                            Button(action: { viewModel.registerCardTap(card) }) {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(card.isLit ? Color.blue : Color(red: 0.18, green: 0.2, blue: 0.24))
                                    .frame(height: 100)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(card.isLit ? Color.white.opacity(0.6) : Color.clear, lineWidth: 2)
                                    )
                                    .shadow(color: card.isLit ? Color.blue.opacity(0.5) : Color.clear, radius: 8)
                            }
                        }
                    }
                    .padding(24)
                    
                    Spacer()
                }
            } else if viewModel.isGameOver {
                ResultView(gameName: "Light It Up", score: viewModel.score, accentColor: .blue) {
                    let coords = locationService.getCurrentCoordinates()
                    statsVM.appendSession(mode: .lightItUp, score: viewModel.score, lat: coords.latitude, lon: coords.longitude, difficulty: statsVM.selectedDifficulty)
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