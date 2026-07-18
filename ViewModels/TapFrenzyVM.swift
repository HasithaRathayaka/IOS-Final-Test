import Foundation
import SwiftUI
import Combine

class TapFrenzyVM: ObservableObject {
    @Published var score: Int = 0
    @Published var timeRemaining: Double = 10.0
    @Published var initialDuration: Double = 10.0
    @Published var isGameActive: Bool = false
    @Published var isGameOver: Bool = false
    @Published var targetPositionX: Double = 0.5
    @Published var targetPositionY: Double = 0.5
    @Published var difficulty: DifficultyMode = .medium
    
    private var timerCancellable: AnyCancellable?
    
    func startGame(difficulty: DifficultyMode = .medium) {
        self.difficulty = difficulty
        score = 0
        initialDuration = difficulty.tapFrenzyDuration
        timeRemaining = initialDuration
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
            
            let interval = difficulty.tapFrenzyRelocateInterval
            if Int((timeRemaining * 10).rounded()) % interval == 0 {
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
