import Foundation
import SwiftUI
import Combine

class TapFrenzyVM: ObservableObject {
    @Published var score: Int = 0
    @Published var timeRemaining: Double = 10.0
    @Published var totalTime: Double = 10.0
    @Published var isGameActive: Bool = false
    @Published var isGameOver: Bool = false
    @Published var targetPositionX: Double = 0.5
    @Published var targetPositionY: Double = 0.5
    @Published var currentDifficulty: DifficultyMode = .medium
    
    private var timerCancellable: AnyCancellable?
    
    func startGame(difficulty: DifficultyMode = .medium) {
        currentDifficulty = difficulty
        score = 0
        
        switch difficulty {
        case .easy:
            totalTime = 15.0
        case .medium:
            totalTime = 10.0
        case .hard:
            totalTime = 6.0
        }
        
        timeRemaining = totalTime
        isGameOver = false
        isGameActive = true
        resetTargetPosition()
        
        timerCancellable = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] (_: Date) in
                self?.updateTimer()
            }
    }
    
    func registerTap() {
        guard isGameActive else { return }
        score += 1
        resetTargetPosition()
    }
    
    private func updateTimer() {
        if timeRemaining > 0.1 {
            timeRemaining -= 0.1
            
            let moveInterval: Int
            switch currentDifficulty {
            case .easy: moveInterval = 20
            case .medium: moveInterval = 15
            case .hard: moveInterval = 8
            }
            
            if Int(timeRemaining * 10) % moveInterval == 0 {
                resetTargetPosition()
            }
        } else {
            timeRemaining = 0
            isGameActive = false
            isGameOver = true
            timerCancellable?.cancel()
        }
    }
    
    func resetTargetPosition() {
        targetPositionX = Double.random(in: 0.15...0.85)
        targetPositionY = Double.random(in: 0.2...0.8)
    }
}
