import SwiftUI

struct StatsTab: View {
    @EnvironmentObject var statsVM: StatsVM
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
                Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        HStack(spacing: 12) {
                            ScoreBadge(title: "TOTAL MATCHES", value: "\(statsVM.sessions.count)", color: .blue)
                            ScoreBadge(title: "ALL-TIME BEST", value: "\(absoluteMaxScore)", color: .yellow)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Score Evolution Performance")
                                .font(.headline).foregroundColor(.white)
                            
                            Picker("Chart Target Mode", selection: $selectedChartMode) {
                                ForEach(GameMode.allCases, id: \.self) { mode in
                                    Text(mode.rawValue).tag(mode)
                                }
                            }
                            .pickerStyle(.segmented)
                            .padding(.bottom, 8)
                            
                            if chartDataItems.isEmpty {
                                Text("No match data logged for this mode yet.")
                                    .font(.caption).foregroundColor(.gray)
                                    .frame(maxWidth: .infinity, minHeight: 150)
                            } else {
                            
                                HStack(alignment: .bottom, spacing: 14) {
                                    let maxScoreInChart = chartDataItems.map { $0.score }.max() ?? 1
                                    
                                    ForEach(0..<chartDataItems.count, id: \.self) { index in
                                        VStack(spacing: 8) {
                                            Spacer()
                                            
                                            Text("\(chartDataItems[index].score)")
                                                .font(.system(size: 10, weight: .bold))
                                                .foregroundColor(.white)
                                            
                                            // Dynamic bar sizing calculation
                                            RoundedRectangle(cornerRadius: 6)
                                                .fill(chartColor(for: selectedChartMode))
                                                .frame(height: CGFloat(chartDataItems[index].score) / CGFloat(maxScoreInChart == 0 ? 1 : maxScoreInChart) * 120)
                                            
                                            Text("G\(index + 1)")
                                                .font(.caption2)
                                                .foregroundColor(.gray)
                                        }
                                    }
                                }
                                .frame(height: 170)
                                .padding(.horizontal, 8)
                            }
                        }
                        .padding().background(Color(red: 0.13, green: 0.15, blue: 0.19)).cornerRadius(16).padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Recent Match Logs Summary").font(.headline).foregroundColor(.white).padding(.horizontal)
                            
                            if statsVM.sessions.isEmpty {
                                Text("Play a match game loop to track historical data stats logs.")
                                    .font(.subheadline).foregroundColor(.gray)
                                    .padding().frame(maxWidth: .infinity)
                            } else {
                                ForEach(statsVM.sessions) { session in
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(session.mode.rawValue).font(.body).bold().foregroundColor(.white)
                                            Text(session.timestamp.formatted(date: .abbreviated, time: .shortened)).font(.caption2).foregroundColor(.gray)
                                        }
                                        Spacer()
                                        Text("\(session.score) pts").font(.headline).foregroundColor(chartColor(for: session.mode))
                                    }
                                    .padding().background(Color(red: 0.13, green: 0.15, blue: 0.19)).cornerRadius(12).padding(.horizontal)
                                }
                            }
                        }
                    }
                    .padding(.top)
                }
            }
            .navigationTitle("Performance Engine")
            .onAppear { statsVM.loadSessions() }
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
