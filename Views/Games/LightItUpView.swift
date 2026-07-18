import SwiftUI

struct LightItUpView: View {
    @StateObject private var viewModel = LightItUpVM()
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var locationService: LocationService
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            if !viewModel.isGameActive && !viewModel.isGameOver {
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Text("LIGHT IT UP")
                            .font(.system(size: 36, weight: .black, design: .rounded))
                            .foregroundColor(.blue)
                        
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
                    
                    Text("Tap the illuminated shapes before they clear out! Speed increases per level segment.")
                        .font(.body)
                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                    
                    Button(action: {
                        viewModel.initializeGame(difficulty: appSettings.difficulty)
                    }) {
                        Text("Start Speed Challenge")
                            .font(.headline)
                            .bold()
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal, 40)
                }
            } else if viewModel.isGameActive {
                VStack(spacing: 20) {
                    HStack(spacing: 8) {
                        ScoreBadge(title: "SCORE", value: "\(viewModel.score)", color: .white)
                        ScoreBadge(title: "LEVEL", value: "\(viewModel.configurations[viewModel.currentLevelIndex].levelNumber)", color: .blue)
                        ScoreBadge(title: "MODE", value: appSettings.difficulty.rawValue, color: appSettings.difficulty.color)
                        ScoreBadge(title: "TIME", value: String(format: "%.1fs", viewModel.timeRemaining), color: .red)
                    }
                    .padding(.horizontal, 8)
                    .padding(.top)
                    
                    Spacer()
                    
                    let items = Array(repeating: GridItem(.flexible(), spacing: 16), count: 3)
                    
                    LazyVGrid(columns: items, spacing: 16) {
                        ForEach(viewModel.gridCards) { card in
                            Button(action: { viewModel.registerCardTap(card) }) {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(card.isLit ? Color.blue : appSettings.cardBackgroundColor(for: colorScheme))
                                    .frame(height: 100)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(card.isLit ? Color.white.opacity(0.8) : appSettings.cardBorderColor(for: colorScheme), lineWidth: 2)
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
                    statsVM.appendSession(mode: .lightItUp, score: viewModel.score, lat: coords.latitude, lon: coords.longitude)
                    dismiss()
                }
            }
        }
        .navigationBarBackButtonHidden(viewModel.isGameActive)
    }
}