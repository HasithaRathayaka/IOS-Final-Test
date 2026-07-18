import SwiftUI

struct StatsTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    @State private var selectedChartMode: GameMode = .tapFrenzy
    
    private var absoluteMaxScore: Int {
        statsVM.sessions.map { $0.score }.max() ?? 0
    }
    
    private var filteredSessions: [GameSession] {
        statsVM.sessions.filter { $0.mode == selectedChartMode }
    }
    
    private var chartDataItems: [GameSession] {
        Array(filteredSessions.prefix(7).reversed())
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        HStack(spacing: 12) {
                            ScoreBadge(title: "TOTAL MATCHES", value: "\(statsVM.sessions.count)", color: .blue)
                            ScoreBadge(title: "ALL-TIME BEST", value: "\(absoluteMaxScore)", color: .yellow)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Score Evolution Performance")
                                .font(.headline)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                            
                            Picker("Chart Target Mode", selection: $selectedChartMode) {
                                ForEach(GameMode.allCases, id: \.self) { mode in
                                    Text(mode.rawValue).tag(mode)
                                }
                            }
                            .pickerStyle(.segmented)
                            .padding(.bottom, 8)
                            
                            if chartDataItems.isEmpty {
                                Text("No match data logged for this mode yet.")
                                    .font(.caption)
                                    .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                    .frame(maxWidth: .infinity, minHeight: 150)
                            } else {
                                HStack(alignment: .bottom, spacing: 14) {
                                    let maxScoreInChart = chartDataItems.map { $0.score }.max() ?? 1
                                    
                                    ForEach(0..<chartDataItems.count, id: \.self) { index in
                                        VStack(spacing: 8) {
                                            Spacer()
                                            
                                            Text("\(chartDataItems[index].score)")
                                                .font(.system(size: 10, weight: .bold))
                                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                            
                                            RoundedRectangle(cornerRadius: 6)
                                                .fill(chartColor(for: selectedChartMode))
                                                .frame(height: CGFloat(chartDataItems[index].score) / CGFloat(maxScoreInChart == 0 ? 1 : maxScoreInChart) * 120)
                                            
                                            Text("G\(index + 1)")
                                                .font(.caption2)
                                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                        }
                                    }
                                }
                                .frame(height: 170)
                                .padding(.horizontal, 8)
                            }
                        }
                        .padding()
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Recent Match Logs Summary")
                                .font(.headline)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                .padding(.horizontal)
                            
                            if statsVM.sessions.isEmpty {
                                Text("Play a match game loop to track historical data stats logs.")
                                    .font(.subheadline)
                                    .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                    .padding()
                                    .frame(maxWidth: .infinity)
                            } else {
                                ForEach(statsVM.sessions) { session in
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(session.mode.rawValue)
                                                .font(.body).bold()
                                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                            Text(session.timestamp.formatted(date: .abbreviated, time: .shortened))
                                                .font(.caption2)
                                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                        }
                                        Spacer()
                                        Text("\(session.score) pts")
                                            .font(.headline)
                                            .foregroundColor(chartColor(for: session.mode))
                                    }
                                    .padding()
                                    .background(appSettings.cardBackgroundColor(for: colorScheme))
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                                    )
                                    .padding(.horizontal)
                                }
                            }
                        }
                    }
                    .padding(.top)
                    .padding(.bottom, 90)
                }
            }
            .navigationTitle("Stats")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func chartColor(for mode: GameMode) -> Color {
        switch mode {
        case .tapFrenzy: return .orange
        case .lightItUp: return .blue
        case .quizRush: return .purple
        }
    }
}
