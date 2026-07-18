import Foundation
import SwiftUI
import Combine

struct DailyChallengeItem: Identifiable {
    let id: String
    let gameMode: GameMode
    let title: String
    let objective: String
    let targetScore: Int
    let modifier: String
    let bonusPoints: Int
    let icon: String
    let accentColor: Color
}

class DailyChallengeManager: ObservableObject {
    @AppStorage("last_completed_daily_challenge_date") var lastCompletedDateString: String = "" {
        willSet { objectWillChange.send() }
    }
    
    static let shared = DailyChallengeManager()
    
    private let challengesPool: [DailyChallengeItem] = [
        DailyChallengeItem(
            id: "sun_tap",
            gameMode: .tapFrenzy,
            title: "Sunday Tap Blitz",
            objective: "Score 15+ Points in Tap Frenzy",
            targetScore: 15,
            modifier: "2x Relocation Speed",
            bonusPoints: 100,
            icon: "hand.tap.fill",
            accentColor: .orange
        ),
        DailyChallengeItem(
            id: "mon_light",
            gameMode: .lightItUp,
            title: "Monday Light Surge",
            objective: "Score 40+ Points in Light It Up",
            targetScore: 40,
            modifier: "Rapid Illumination",
            bonusPoints: 120,
            icon: "lightbulb.fill",
            accentColor: .blue
        ),
        DailyChallengeItem(
            id: "tue_quiz",
            gameMode: .quizRush,
            title: "Tuesday Brain Rush",
            objective: "Score 30+ Points in Quiz Rush",
            targetScore: 30,
            modifier: "Trivia Speed Test",
            bonusPoints: 150,
            icon: "brain.head.profile",
            accentColor: .purple
        ),
        DailyChallengeItem(
            id: "wed_tap",
            gameMode: .tapFrenzy,
            title: "Wednesday Reflex Dash",
            objective: "Score 20+ Points in Tap Frenzy",
            targetScore: 20,
            modifier: "Frenzy Target Nodes",
            bonusPoints: 140,
            icon: "bolt.fill",
            accentColor: .orange
        ),
        DailyChallengeItem(
            id: "thu_light",
            gameMode: .lightItUp,
            title: "Thursday Grid Overdrive",
            objective: "Score 60+ Points in Light It Up",
            targetScore: 60,
            modifier: "Overdrive Grid",
            bonusPoints: 160,
            icon: "sparkles",
            accentColor: .blue
        ),
        DailyChallengeItem(
            id: "fri_quiz",
            gameMode: .quizRush,
            title: "Friday Mind Master",
            objective: "Score 50+ Points in Quiz Rush",
            targetScore: 50,
            modifier: "Mastermind Questions",
            bonusPoints: 180,
            icon: "pencil.and.outline",
            accentColor: .purple
        ),
        DailyChallengeItem(
            id: "sat_tap",
            gameMode: .tapFrenzy,
            title: "Saturday Frenzy Finale",
            objective: "Score 25+ Points in Tap Frenzy",
            targetScore: 25,
            modifier: "Maximum Reflex Speed",
            bonusPoints: 200,
            icon: "trophy.fill",
            accentColor: .orange
        )
    ]
    
    var todayDateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
    
    var currentChallenge: DailyChallengeItem {
        let weekday = Calendar.current.component(.weekday, from: Date()) // 1 = Sunday ... 7 = Saturday
        let index = (weekday - 1) % challengesPool.count
        return challengesPool[index]
    }
    
    var isTodayCompleted: Bool {
        return lastCompletedDateString == todayDateString
    }
    
    func markTodayCompleted() {
        lastCompletedDateString = todayDateString
    }
    
    var timeUntilResetFormatted: String {
        let calendar = Calendar.current
        let now = Date()
        if let tomorrow = calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: now)) {
            let diff = calendar.dateComponents([.hour, .minute], from: now, to: tomorrow)
            let hours = diff.hour ?? 0
            let minutes = diff.minute ?? 0
            return String(format: "%02dh %02dm", hours, minutes)
        }
        return "24h 00m"
    }
}
