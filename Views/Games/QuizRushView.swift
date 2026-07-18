import SwiftUI

struct QuizRushView: View {
    var isDailyChallenge: Bool = false
    var challengeTargetScore: Int = 0
    var challengeBonusPoints: Int = 0
    
    @StateObject private var viewModel = QuizRushVM()
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var locationService: LocationService
    @EnvironmentObject var appSettings: AppSettings
    @EnvironmentObject var dailyManager: DailyChallengeManager
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            if viewModel.isLoading {
                VStack(spacing: 16) {
                    ProgressView()
                        .tint(.purple)
                        .scaleEffect(1.5)
                    Text("Fetching Live Trivia...")
                        .font(.headline)
                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                }
            } else if !viewModel.isGameOver {
                VStack(spacing: 24) {
                    // Header Status
                    HStack(spacing: 8) {
                        ScoreBadge(title: "QUESTION", value: "\(viewModel.currentQuestionIndex + 1)/\(viewModel.questions.count)", color: .purple)
                        ScoreBadge(title: "MODE", value: appSettings.difficulty.rawValue, color: appSettings.difficulty.color)
                        ScoreBadge(title: "SCORE", value: "\(viewModel.score)", color: .green)
                    }
                    .padding(.horizontal, 8)
                    
                    Spacer()
                    
                    // Question Display Card
                    if viewModel.currentQuestionIndex < viewModel.questions.count {
                        let currentQuestion = viewModel.questions[viewModel.currentQuestionIndex]
                        
                        VStack(spacing: 20) {
                            Text(currentQuestion.question)
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                .multilineTextAlignment(.center)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(appSettings.cardBackgroundColor(for: colorScheme))
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                                )
                                .padding(.horizontal)
                            
                            // Answer Choices Buttons
                            VStack(spacing: 14) {
                                ForEach(currentQuestion.answers, id: \.self) { answer in
                                    let isSelected = viewModel.selectedAnswer == answer
                                    let isCorrect = answer == currentQuestion.correctAnswer
                                    
                                    Button(action: {
                                        viewModel.submitAnswer(answer)
                                    }) {
                                        HStack {
                                            Text(answer)
                                                .font(.headline)
                                                .foregroundColor(.white)
                                            
                                            Spacer()
                                            
                                            if viewModel.isAnswered {
                                                if isCorrect {
                                                    Image(systemName: "checkmark.circle.fill")
                                                        .font(.title3)
                                                        .foregroundColor(.white)
                                                } else if isSelected {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .font(.title3)
                                                        .foregroundColor(.white)
                                                }
                                            }
                                        }
                                        .padding()
                                        .frame(maxWidth: .infinity)
                                        .background(buttonBackgroundColor(isAnswered: viewModel.isAnswered, isSelected: isSelected, isCorrect: isCorrect))
                                        .cornerRadius(12)
                                        .shadow(color: buttonShadowColor(isAnswered: viewModel.isAnswered, isSelected: isSelected, isCorrect: isCorrect), radius: 5)
                                    }
                                    .disabled(viewModel.isAnswered)
                                    .padding(.horizontal)
                                }
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding(.top)
            } else {
                let finalScore = (isDailyChallenge && viewModel.score >= challengeTargetScore) ? (viewModel.score + challengeBonusPoints) : viewModel.score
                
                ResultView(gameName: "Quiz Rush", score: finalScore, accentColor: .purple) {
                    if isDailyChallenge && viewModel.score >= challengeTargetScore {
                        dailyManager.markTodayCompleted()
                    }
                    let coords = locationService.getCurrentCoordinates()
                    statsVM.appendSession(mode: .quizRush, score: finalScore, lat: coords.latitude, lon: coords.longitude)
                    dismiss()
                }
            }
        }
        .navigationBarBackButtonHidden(!viewModel.isGameOver && !viewModel.isLoading)
        .onAppear {
            viewModel.fetchQuestions(difficulty: appSettings.difficulty)
        }
    }
    
    private func buttonBackgroundColor(isAnswered: Bool, isSelected: Bool, isCorrect: Bool) -> Color {
        if isAnswered {
            if isCorrect {
                return Color.green
            } else if isSelected {
                return Color.red
            } else {
                return Color.purple.opacity(0.3)
            }
        } else {
            return Color.purple.opacity(0.85)
        }
    }
    
    private func buttonShadowColor(isAnswered: Bool, isSelected: Bool, isCorrect: Bool) -> Color {
        if isAnswered {
            if isCorrect {
                return Color.green.opacity(0.5)
            } else if isSelected {
                return Color.red.opacity(0.5)
            } else {
                return Color.clear
            }
        } else {
            return Color.purple.opacity(0.3)
        }
    }
}
