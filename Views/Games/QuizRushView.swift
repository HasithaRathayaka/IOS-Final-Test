import SwiftUI

struct QuizRushView: View {
    var isDailyChallenge: Bool = false
    @StateObject private var viewModel = QuizRushVM()
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var locationService: LocationService
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
            
            if viewModel.isLoading {
                VStack(spacing: 16) {
                    ProgressView()
                        .tint(.purple)
                        .scaleEffect(1.5)
                    Text("Fetching Live Trivia...")
                        .font(.headline)
                        .foregroundColor(.gray)
                }
            } else if !viewModel.isGameOver {
        
                VStack(spacing: 24) {
                    // Header Status
                    HStack {
                        ScoreBadge(title: "QUESTION", value: "\(viewModel.currentQuestionIndex + 1)/\(viewModel.questions.count)", color: .purple)
                        ScoreBadge(title: "SCORE", value: "\(viewModel.score)", color: .green)
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    // Question Display Card
                    if viewModel.currentQuestionIndex < viewModel.questions.count {
                        let currentQuestion = viewModel.questions[viewModel.currentQuestionIndex]
                        
                        VStack(spacing: 20) {
                            Text(currentQuestion.question)
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color(red: 0.13, green: 0.15, blue: 0.19))
                                .cornerRadius(16)
                                .padding(.horizontal)
                            
                            // Answer Choices Buttons
                            VStack(spacing: 14) {
                                ForEach(currentQuestion.allAnswers, id: \.self) { answer in
                                    Button(action: {
                                        viewModel.submitAnswer(answer)
                                    }) {
                                        Text(answer)
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .padding()
                                            .frame(maxWidth: .infinity)
                                            .background(Color.purple.opacity(0.8))
                                            .cornerRadius(12)
                                            .shadow(color: .purple.opacity(0.3), radius: 5)
                                    }
                                    .padding(.horizontal)
                                }
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding(.top)
            } else {
                // Game Over / Results View
                ResultView(gameName: "Quiz Rush", score: viewModel.score, accentColor: .purple) {
                    let coords = locationService.getCurrentCoordinates()
                    statsVM.appendSession(mode: .quizRush, score: viewModel.score, lat: coords.latitude, lon: coords.longitude)
                    if isDailyChallenge {
                        DailyChallengeManager.shared.markTodayAsCompleted()
                    }
                    dismiss()
                }
            }
        }
        .navigationBarBackButtonHidden(!viewModel.isGameOver && !viewModel.isLoading)
        .onAppear {
            viewModel.fetchQuestions()
        }
    }
}
