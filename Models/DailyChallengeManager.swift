import Foundation
import SwiftUI
import Combine

struct DailyChallengeInfo {
    let dateString: String
    let gameMode: GameMode
    let title: String
    let targetGoal: String
    let modifier: String
    let bonusPoints: Int
    let iconName: String
    let accentColor: Color
}

class DailyChallengeManager: ObservableObject {
    static let shared = DailyChallengeManager()
    
    @AppStorage("lastCompletedDailyChallengeDate") var lastCompletedDateString: String = ""
    
    var todayDateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }
    
    var isTodayCompleted: Bool {
        return lastCompletedDateString == todayDateString
    }
    
    func markTodayAsCompleted() {
        DispatchQueue.main.async {
            self.lastCompletedDateString = self.todayDateString
            self.objectWillChange.send()
        }
    }
    
    func resetCompletion() {
        DispatchQueue.main.async {
            self.lastCompletedDateString = ""
            UserDefaults.standard.removeObject(forKey: "lastCompletedDailyChallengeDate")
            UserDefaults.standard.synchronize()
            self.objectWillChange.send()
        }
    }
    
    var todayChallenge: DailyChallengeInfo {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day], from: Date())
        let dayNumber = (components.year ?? 2026) * 366 + (components.month ?? 1) * 31 + (components.day ?? 1)
        
        let challenges: [DailyChallengeInfo] = [
            DailyChallengeInfo(
                dateString: todayDateString,
                gameMode: .tapFrenzy,
                title: "Tap Frenzy Speed Burst",
                targetGoal: "Score 15+ Points",
                modifier: "2x Target Speed",
                bonusPoints: 100,
                iconName: "hand.tap.fill",
                accentColor: .orange
            ),
            DailyChallengeInfo(
                dateString: todayDateString,
                gameMode: .lightItUp,
                title: "Light It Up Grid Master",
                targetGoal: "Reach Level 3",
                modifier: "Fast Tile Glow",
                bonusPoints: 150,
                iconName: "lightbulb.fill",
                accentColor: .blue
            ),
            DailyChallengeInfo(
                dateString: todayDateString,
                gameMode: .quizRush,
                title: "Quiz Rush Brainiac",
                targetGoal: "Answer 10 Questions",
                modifier: "10 Question Marathon",
                bonusPoints: 200,
                iconName: "pencil.and.outline",
                accentColor: .purple
            )
        ]
        
        let index = abs(dayNumber) % challenges.count
        let template = challenges[index]
        return DailyChallengeInfo(
            dateString: todayDateString,
            gameMode: template.gameMode,
            title: template.title,
            targetGoal: template.targetGoal,
            modifier: template.modifier,
            bonusPoints: template.bonusPoints,
            iconName: template.iconName,
            accentColor: template.accentColor
        )
    }
}
