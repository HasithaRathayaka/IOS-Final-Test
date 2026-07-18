import Foundation
import SwiftUI
import Combine

class StatsVM: ObservableObject {
    @AppStorage("gameHistoryLog") private var historyData: String = "[]"
    @AppStorage("selectedDifficulty") var selectedDifficulty: DifficultyMode = .medium
    @Published var sessions: [GameSession] = []
    
    init() {
        loadSessions()
    }
    
    func loadSessions() {
        if let data = historyData.data(using: .utf8),
           let decoded = try? JSONDecoder().decode([GameSession].self, from: data) {
            DispatchQueue.main.async {
                self.sessions = decoded
            }
        }
    }
    
    func appendSession(mode: GameMode, score: Int, lat: Double, lon: Double, difficulty: DifficultyMode? = nil) {
        loadSessions()
        let sessionDifficulty = difficulty ?? selectedDifficulty
        let newSession = GameSession(id: UUID(), mode: mode, score: score, timestamp: Date(), latitude: lat, longitude: lon, difficulty: sessionDifficulty)
        sessions.insert(newSession, at: 0)
        
        if let encoded = try? JSONEncoder().encode(sessions) {
            historyData = String(data: encoded, encoding: .utf8) ?? "[]"
        }
    }
    
    func sessions(for difficulty: DifficultyMode) -> [GameSession] {
        sessions.filter { $0.difficulty == difficulty }
    }
    
    func getHighScore(for mode: GameMode, difficulty: DifficultyMode? = nil) -> Int {
        let diff = difficulty ?? selectedDifficulty
        return sessions.filter { $0.mode == mode && $0.difficulty == diff }.map { $0.score }.max() ?? 0
    }
    
    func getTotalGames(for mode: GameMode, difficulty: DifficultyMode? = nil) -> Int {
        let diff = difficulty ?? selectedDifficulty
        return sessions.filter { $0.mode == mode && $0.difficulty == diff }.count
    }
    
    func getAllTimeBest(for difficulty: DifficultyMode) -> Int {
        sessions.filter { $0.difficulty == difficulty }.map { $0.score }.max() ?? 0
    }
    
    func clearAllHistory() {
        DispatchQueue.main.async {
            self.historyData = "[]"
            self.sessions = []
            UserDefaults.standard.removeObject(forKey: "gameHistoryLog")
            UserDefaults.standard.synchronize()
            self.objectWillChange.send()
        }
    }
}
