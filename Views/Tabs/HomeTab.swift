import SwiftUI

struct HomeTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @ObservedObject var dailyManager = DailyChallengeManager.shared
    
    var body: some View {
        let challenge = dailyManager.todayChallenge
        let isCompleted = dailyManager.isTodayCompleted
        
        NavigationStack {
            ZStack {

                Color(red: 0.04, green: 0.05, blue: 0.11).ignoresSafeArea()

                VStack {
                    Circle()
                        .fill(Color.purple.opacity(0.08))
                        .frame(width: 350, height: 350)
                        .blur(radius: 70)
                        .offset(y: -100)
                    Spacer()
                }
                .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                
                        // Header Section
                        VStack(spacing: 8) {
                            Image(systemName: "gamecontroller.fill")
                                .font(.system(size: 32))
                                .foregroundStyle(
                                    LinearGradient(colors: [Color.blue, Color.purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                                )
                                .shadow(color: .purple.opacity(0.5), radius: 10)
                            
                            HStack(spacing: 6) {
                                Text("GAME")
                                    .font(.system(size: 28, weight: .black))
                                    .foregroundColor(.white)
                                Text("HUB")
                                    .font(.system(size: 28, weight: .black))
                                    .foregroundColor(Color(red: 0.45, green: 0.35, blue: 0.9))
                            }
                            
                            Text("Play. Track. Challenge.")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.gray.opacity(0.8))
                        }
                        .padding(.top, 20)
                        
                        // Daily Challenge Dashboard Card
                        ZStack(alignment: .top) {
                            
                            VStack(spacing: 12) {
                                Text(isCompleted ? "DAILY CHALLENGE • COMPLETED ✓" : "DAILY CHALLENGE")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(isCompleted ? .green : .gray)
                                    .tracking(1.5)
                                    .padding(.top, 32)
                                
                                Text(isCompleted ? "FINISHED TODAY!" : challenge.title.uppercased())
                                    .font(.system(size: 22, weight: .black, design: .rounded))
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                                
                                Text(isCompleted ? "You have finished the daily challenge!" : "\(challenge.gameMode.rawValue) • \(challenge.bonusPoints) PTS BONUS")
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundColor(isCompleted ? .green : .gray)
                                    .tracking(0.5)
                                
                                Text(isCompleted ? "Check back tomorrow for a new game!" : "Target: \(challenge.targetGoal)")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray.opacity(0.8))
                                    .padding(.bottom, 8)
                                
                                // Action Button
                                NavigationLink(destination: DailyChallengeView().preferredColorScheme(.dark)) {
                                    HStack(spacing: 8) {
                                        Text(isCompleted ? "View Completed Status ✓" : "Start Now")
                                            .font(.system(size: 16, weight: .bold))
                                        Image(systemName: isCompleted ? "checkmark.circle.fill" : "arrow.right")
                                            .font(.system(size: 14, weight: .bold))
                                    }
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 14)
                                    .background(isCompleted ? Color.green.opacity(0.8) : Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .cornerRadius(24)
                                }
                            }
                            .padding(20)
                            .background(Color(red: 0.08, green: 0.10, blue: 0.20))
                            .cornerRadius(28)
                            .overlay(
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(isCompleted ? Color.green.opacity(0.3) : Color.white.opacity(0.05), lineWidth: 1)
                            )
                            .padding(.top, 24)
                            
                            // Floating Trophy/Checkmark Badge
                            ZStack {
                                Circle()
                                    .fill(isCompleted ? Color.green : Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .frame(width: 54, height: 54)
                                    .shadow(color: (isCompleted ? Color.green : Color.black).opacity(0.3), radius: 5)
                                
                                Image(systemName: isCompleted ? "checkmark.seal.fill" : "trophy.fill")
                                    .font(.system(size: 22))
                                    .foregroundColor(isCompleted ? .white : .orange)
                            }
                            .offset(y: -2)
                        }
                        .padding(.horizontal)
                        
                        // Section Header
                        HStack {
                            Text("GAME MODES")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(.gray)
                                .tracking(1)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                        
                        // Game Modes List
                        VStack(spacing: 14) {
                            // Tap Frenzy
                            NavigationLink(destination: TapFrenzyView().preferredColorScheme(.dark)) {
                                VisualGameCard(
                                    title: "Tap Frenzy",
                                    subtitle: "Test your tapping speed",
                                    iconName: "hand.tap.fill",
                                    iconColor: .orange
                                )
                            }
                            
                            // Light It Up
                            NavigationLink(destination: LightItUpView().preferredColorScheme(.dark)) {
                                VisualGameCard(
                                    title: "Light It Up",
                                    subtitle: "Light up the board",
                                    iconName: "lightbulb.fill",
                                    iconColor: .blue
                                )
                            }
                            
                            // Quiz Rush
                            NavigationLink(destination: QuizRushView().preferredColorScheme(.dark)) {
                                VisualGameCard(
                                    title: "Quiz Rush",
                                    subtitle: "Answer. Score. Win!",
                                    iconName: "pencil.and.outline",
                                    iconColor: .purple
                                )
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 24)
                }
            }
        }
    }
}

// Game Card Sub-Component
struct VisualGameCard: View {
    let title: String
    let subtitle: String
    let iconName: String
    let iconColor: Color
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.02))
                    .frame(width: 50, height: 50)
                
                Image(systemName: iconName)
                    .font(.system(size: 22))
                    .foregroundColor(iconColor)
            }
            
            // Text
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gray.opacity(0.5))
        }
        .padding(.all, 14)
        .background(Color(red: 0.06, green: 0.08, blue: 0.15))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.03), lineWidth: 1)
        )
    }
}
