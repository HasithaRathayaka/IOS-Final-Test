import SwiftUI

struct DailyChallengeView: View {
    @EnvironmentObject var appSettings: AppSettings
    @EnvironmentObject var dailyManager: DailyChallengeManager
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        let challenge = dailyManager.currentChallenge
        
        ZStack {
            appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                // Challenge Details Container
                VStack(spacing: 18) {
                    if dailyManager.isTodayCompleted {
                        ZStack {
                            Circle()
                                .fill(Color.green.opacity(0.15))
                                .frame(width: 72, height: 72)
                            
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 48))
                                .foregroundColor(.green)
                        }
                        
                        VStack(spacing: 6) {
                            Text("CHALLENGE COMPLETED!")
                                .font(.title3)
                                .fontWeight(.black)
                                .foregroundColor(.green)
                            
                            Text("You completed today's daily challenge and earned +\(challenge.bonusPoints) Bonus PTS!")
                                .font(.subheadline)
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 12)
                        }
                    } else {
                        ZStack {
                            Circle()
                                .fill(challenge.accentColor.opacity(0.15))
                                .frame(width: 72, height: 72)
                            
                            Image(systemName: challenge.icon)
                                .font(.system(size: 40))
                                .foregroundColor(challenge.accentColor)
                        }
                        
                        VStack(spacing: 6) {
                            Text(challenge.title)
                                .font(.title3)
                                .fontWeight(.black)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                            
                            Text("Complete today's challenge objective to earn bonus statistics and rewards!")
                                .font(.subheadline)
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 12)
                        }
                    }
                    
                    Divider()
                        .background(appSettings.cardBorderColor(for: colorScheme))
                        .padding(.horizontal, 8)
                    
                    VStack(spacing: 12) {
                        HStack {
                            Text("Game Mode")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(challenge.gameMode.rawValue)
                                .fontWeight(.semibold)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                        }
                        
                        HStack {
                            Text("Objective")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(challenge.objective)
                                .fontWeight(.semibold)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                        }
                        
                        HStack {
                            Text("Modifier")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(challenge.modifier)
                                .fontWeight(.semibold)
                                .foregroundColor(.yellow)
                        }
                        
                        HStack {
                            Text("Reward Bonus")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text("+\(challenge.bonusPoints) PTS")
                                .fontWeight(.bold)
                                .foregroundColor(.green)
                        }
                        
                        HStack {
                            Text("Next Challenge Reset")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(dailyManager.timeUntilResetFormatted)
                                .font(.system(size: 13, weight: .bold, design: .monospaced))
                                .foregroundColor(.orange)
                        }
                    }
                    .font(.subheadline)
                    .padding(.horizontal, 8)
                }
                .padding(20)
                .background(appSettings.cardBackgroundColor(for: colorScheme))
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(dailyManager.isTodayCompleted ? Color.green.opacity(0.4) : appSettings.cardBorderColor(for: colorScheme), lineWidth: dailyManager.isTodayCompleted ? 2 : 1)
                )
                .padding(.horizontal)
                
                Spacer()
                
                NavigationLink(destination: challengeDestinationView(for: challenge)) {
                    HStack {
                        Text(dailyManager.isTodayCompleted ? "Replay Today's Challenge" : "Start Daily Challenge")
                            .font(.headline)
                            .fontWeight(.bold)
                        Image(systemName: dailyManager.isTodayCompleted ? "arrow.clockwise" : "play.fill")
                            .font(.subheadline)
                    }
                    .foregroundColor(.white)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity)
                    .background(dailyManager.isTodayCompleted ? Color.gray : challenge.accentColor)
                    .cornerRadius(16)
                    .shadow(color: (dailyManager.isTodayCompleted ? Color.gray : challenge.accentColor).opacity(0.4), radius: 8)
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
            }
        }
        .navigationTitle("Daily Challenge")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    @ViewBuilder
    private func challengeDestinationView(for challenge: DailyChallengeItem) -> some View {
        switch challenge.gameMode {
        case .tapFrenzy:
            TapFrenzyView(isDailyChallenge: true, challengeTargetScore: challenge.targetScore, challengeBonusPoints: challenge.bonusPoints)
        case .lightItUp:
            LightItUpView(isDailyChallenge: true, challengeTargetScore: challenge.targetScore, challengeBonusPoints: challenge.bonusPoints)
        case .quizRush:
            QuizRushView(isDailyChallenge: true, challengeTargetScore: challenge.targetScore, challengeBonusPoints: challenge.bonusPoints)
        }
    }
}
