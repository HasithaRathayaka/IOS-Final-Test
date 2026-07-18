import Foundation
import Combine
import SwiftUI

class LightItUpVM: ObservableObject {
    @Published var gridCards: [Card] = []
    @Published var currentLevelIndex: Int = 0
    @Published var score: Int = 0
    @Published var timeRemaining: Double = 30.0
    @Published var isGameActive: Bool = false
    @Published var isGameOver: Bool = false
    @Published var currentDifficulty: DifficultyMode = .medium
    
    var configurations: [GameLevel] {
        switch currentDifficulty {
        case .easy:
            return [
                GameLevel(levelNumber: 1, gridCount: 3, timeInterval: 2.5, scoreThreshold: 30),
                GameLevel(levelNumber: 2, gridCount: 6, timeInterval: 2.0, scoreThreshold: 70),
                GameLevel(levelNumber: 3, gridCount: 9, timeInterval: 1.5, scoreThreshold: 120)
            ]
        case .medium:
            return [
                GameLevel(levelNumber: 1, gridCount: 3, timeInterval: 1.5, scoreThreshold: 30),
                GameLevel(levelNumber: 2, gridCount: 6, timeInterval: 1.2, scoreThreshold: 70),
                GameLevel(levelNumber: 3, gridCount: 9, timeInterval: 0.9, scoreThreshold: 120)
            ]
        case .hard:
            return [
                GameLevel(levelNumber: 1, gridCount: 3, timeInterval: 0.8, scoreThreshold: 30),
                GameLevel(levelNumber: 2, gridCount: 6, timeInterval: 0.6, scoreThreshold: 70),
                GameLevel(levelNumber: 3, gridCount: 9, timeInterval: 0.4, scoreThreshold: 120)
            ]
        }
    }
    
    private var timer: AnyCancellable?
    private var litTimerCount: Double = 0.0
    
    func initializeGame(difficulty: DifficultyMode = .medium) {
        currentDifficulty = difficulty
        score = 0
        currentLevelIndex = 0
        timeRemaining = 30.0
        isGameOver = false
        isGameActive = true
        loadLevelGrid()
        
        timer = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.processTimerTick()
            }
    }
    
    func loadLevelGrid() {
        let count = configurations[currentLevelIndex].gridCount
        gridCards = (0..<count).map { _ in Card(isLit: false, colorHex: "#0000FF") }
        triggerRandomCardLighting()
    }
    
    func triggerRandomCardLighting() {
        guard !gridCards.isEmpty else { return }
        for i in 0..<gridCards.count { gridCards[i].isLit = false }
        let randomIndex = Int.random(in: 0..<gridCards.count)
        gridCards[randomIndex].isLit = true
        litTimerCount = 0.0
    }
    
    func registerCardTap(_ card: Card) {
        if card.isLit {
            score += 10
            if score >= configurations[currentLevelIndex].scoreThreshold && currentLevelIndex < configurations.count - 1 {
                currentLevelIndex += 1
                loadLevelGrid()
            } else {
                triggerRandomCardLighting()
            }
        } else {
            score = max(0, score - 5)
        }
    }
    
    private func processTimerTick() {
        guard isGameActive else { return }
        
        if timeRemaining > 0.1 {
            timeRemaining -= 0.1
            litTimerCount += 0.1
            
            if litTimerCount >= configurations[currentLevelIndex].timeInterval {
                triggerRandomCardLighting()
            }
        } else {
            timeRemaining = 0
            isGameActive = false
            isGameOver = true
            timer?.cancel()
        }
    }
}
