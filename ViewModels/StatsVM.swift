import Foundation
import SwiftUI
import Combine

class StatsVM: ObservableObject {
    @AppStorage("gameHistoryLog") private var historyData: String = "[]"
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
    
    func appendSession(mode: GameMode, score: Int, lat: Double, lon: Double) {
        loadSessions()
        let newSession = GameSession(id: UUID(), mode: mode, score: score, timestamp: Date(), latitude: lat, longitude: lon)
        sessions.insert(newSession, at: 0)
        
        if let encoded = try? JSONEncoder().encode(sessions) {
            historyData = String(data: encoded, encoding: .utf8) ?? "[]"
        }
    }
    
    func getHighScore(for mode: GameMode) -> Int {
        sessions.filter { $0.mode == mode }.map { $0.score }.max() ?? 0
    }
    
    func getTotalGames(for mode: GameMode) -> Int {
        sessions.filter { $0.mode == mode }.count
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
