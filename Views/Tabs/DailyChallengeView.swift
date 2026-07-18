import SwiftUI

struct DailyChallengeView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var dailyManager = DailyChallengeManager.shared
    
    @ViewBuilder
    private var destinationView: some View {
        switch dailyManager.todayChallenge.gameMode {
        case .tapFrenzy:
            TapFrenzyView(isDailyChallenge: true).preferredColorScheme(.dark)
        case .lightItUp:
            LightItUpView(isDailyChallenge: true).preferredColorScheme(.dark)
        case .quizRush:
            QuizRushView(isDailyChallenge: true).preferredColorScheme(.dark)
        }
    }
    
    var body: some View {
        let challenge = dailyManager.todayChallenge
        let isCompleted = dailyManager.isTodayCompleted
        
        ZStack {
            Color(red: 0.08, green: 0.10, blue: 0.13).ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer()
                
                // Challenge Details Container
                VStack(spacing: 24) {
                    Image(systemName: isCompleted ? "checkmark.seal.fill" : challenge.iconName)
                        .font(.system(size: 54))
                        .foregroundColor(isCompleted ? .green : challenge.accentColor)
                        .shadow(color: (isCompleted ? Color.green : challenge.accentColor).opacity(0.5), radius: 10)
                        .padding(.bottom, 4)
                    
                    VStack(spacing: 8) {
                        Text(isCompleted ? "Challenge Completed! 🎉" : challenge.title)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        Text(isCompleted ? "You have finished the daily challenge! Check back tomorrow for a new game." : "Complete this daily challenge to boost your performance statistics.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 16)
                    }
                    
                    Divider()
                        .background(Color.gray.opacity(0.3))
                        .padding(.horizontal, 8)
                    
                    VStack(spacing: 16) {
                        HStack {
                            Text("Game Mode")
                                .foregroundColor(.gray)
                            Spacer()
                            Text(challenge.gameMode.rawValue)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }
                        
                        HStack {
                            Text("Target Goal")
                                .foregroundColor(.gray)
                            Spacer()
                            Text(challenge.targetGoal)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }
                        
                        HStack {
                            Text("Modifier")
                                .foregroundColor(.gray)
                            Spacer()
                            Text(challenge.modifier)
                                .fontWeight(.semibold)
                                .foregroundColor(.yellow)
                        }
                        
                        HStack {
                            Text("Status")
                                .foregroundColor(.gray)
                            Spacer()
                            Text(isCompleted ? "Completed ✓" : "Available")
                                .fontWeight(.bold)
                                .foregroundColor(isCompleted ? .green : .purple)
                        }
                    }
                    .font(.body)
                    .padding(.horizontal, 8)
                }
                .padding(28)
                .background(Color(red: 0.13, green: 0.16, blue: 0.21))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(isCompleted ? Color.green.opacity(0.4) : Color.white.opacity(0.05), lineWidth: 1.5)
                )
                .padding(.horizontal)
                
                Spacer()
                
                if isCompleted {
                    VStack(spacing: 14) {
                        // Prominent Finished Banner
                        HStack(spacing: 10) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.title3)
                                .foregroundColor(.green)
                            Text("You have finished the daily challenge!")
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green.opacity(0.15))
                        .cornerRadius(14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.green.opacity(0.4), lineWidth: 1)
                        )
                        
                        // Optional Replay Action
                        NavigationLink(destination: destinationView) {
                            HStack {
                                Text("Replay Challenge")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                Image(systemName: "arrow.counterclockwise")
                                    .font(.caption)
                            }
                            .foregroundColor(.gray)
                            .padding(.vertical, 8)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 24)
                } else {
                    NavigationLink(destination: destinationView) {
                        HStack {
                            Text("Start Challenge")
                                .font(.headline)
                            Image(systemName: "play.fill")
                                .font(.subheadline)
                        }
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(challenge.accentColor)
                        .cornerRadius(14)
                        .shadow(color: challenge.accentColor.opacity(0.4), radius: 8)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 24)
                }
            }
        }
        .navigationTitle("Daily Challenge")
        .navigationBarTitleDisplayMode(.inline)
    }
}

