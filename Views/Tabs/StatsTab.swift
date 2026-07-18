import SwiftUI

struct StatsTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @State private var selectedDifficultyFilter: DifficultyMode = .medium
    @State private var selectedChartMode: GameMode = .tapFrenzy
    
    private var difficultySessions: [GameSession] {
        statsVM.sessions(for: selectedDifficultyFilter)
    }
    
    private var absoluteMaxScore: Int {
        statsVM.getAllTimeBest(for: selectedDifficultyFilter)
    }
    
    private var filteredSessions: [GameSession] {
        difficultySessions.filter { $0.mode == selectedChartMode }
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
                        
                        // Difficulty Level Filter Bar
                        VStack(spacing: 8) {
                            Text("SELECT DIFFICULTY FILTER")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(.gray)
                                .tracking(1)
                            
                            HStack(spacing: 8) {
                                ForEach(DifficultyMode.allCases) { diff in
                                    Button(action: {
                                        withAnimation(.easeInOut(duration: 0.2)) {
                                            selectedDifficultyFilter = diff
                                        }
                                    }) {
                                        HStack(spacing: 4) {
                                            Image(systemName: diff.iconName)
                                                .font(.system(size: 12))
                                            Text(diff.rawValue)
                                                .font(.system(size: 13, weight: .bold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 8)
                                        .foregroundColor(selectedDifficultyFilter == diff ? .white : diff.badgeColor)
                                        .background(selectedDifficultyFilter == diff ? diff.badgeColor : Color(red: 0.13, green: 0.15, blue: 0.19))
                                        .cornerRadius(10)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                        
                        HStack(spacing: 12) {
                            ScoreBadge(title: "MATCHES (\(selectedDifficultyFilter.rawValue.uppercased()))", value: "\(difficultySessions.count)", color: selectedDifficultyFilter.badgeColor)
                            ScoreBadge(title: "BEST SCORE", value: "\(absoluteMaxScore)", color: .yellow)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Score Evolution Performance (\(selectedDifficultyFilter.rawValue))")
                                .font(.headline).foregroundColor(.white)
                            
                            Picker("Chart Target Mode", selection: $selectedChartMode) {
                                ForEach(GameMode.allCases, id: \.self) { mode in
                                    Text(mode.rawValue).tag(mode)
                                }
                            }
                            .pickerStyle(.segmented)
                            .padding(.bottom, 8)
                            
                            if chartDataItems.isEmpty {
                                Text("No match data logged for \(selectedChartMode.rawValue) (\(selectedDifficultyFilter.rawValue)) yet.")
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
                            Text("Recent Match Logs (\(selectedDifficultyFilter.rawValue))").font(.headline).foregroundColor(.white).padding(.horizontal)
                            
                            if difficultySessions.isEmpty {
                                Text("No historical match logs recorded for \(selectedDifficultyFilter.rawValue) difficulty mode yet.")
                                    .font(.subheadline).foregroundColor(.gray)
                                    .padding().frame(maxWidth: .infinity)
                            } else {
                                ForEach(difficultySessions) { session in
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            HStack(spacing: 6) {
                                                Text(session.mode.rawValue).font(.body).bold().foregroundColor(.white)
                                                
                                                Text(session.difficulty.rawValue)
                                                    .font(.system(size: 10, weight: .bold))
                                                    .foregroundColor(session.difficulty.badgeColor)
                                                    .padding(.horizontal, 6)
                                                    .padding(.vertical, 2)
                                                    .background(session.difficulty.badgeColor.opacity(0.15))
                                                    .cornerRadius(6)
                                            }
                                            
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
            .onAppear {
                selectedDifficultyFilter = statsVM.selectedDifficulty
                statsVM.loadSessions()
            }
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
