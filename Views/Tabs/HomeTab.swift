import SwiftUI

struct HomeTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var appSettings: AppSettings
    @EnvironmentObject var dailyManager: DailyChallengeManager
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        let challenge = dailyManager.currentChallenge
        
        NavigationStack {
            ZStack {
                Color(red: 0.04, green: 0.05, blue: 0.12).ignoresSafeArea()
                
                // Background subtle ambient wave glow
                VStack {
                    Circle()
                        .fill(Color(red: 0.45, green: 0.25, blue: 0.90).opacity(0.12))
                        .frame(width: 380, height: 380)
                        .blur(radius: 80)
                        .offset(y: -120)
                    Spacer()
                }
                .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        
                        // Header Section
                        VStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.45, green: 0.25, blue: 0.90).opacity(0.25))
                                    .frame(width: 48, height: 48)
                                    .blur(radius: 6)
                                
                                Image(systemName: "gamecontroller.fill")
                                    .font(.system(size: 28))
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [Color(red: 0.4, green: 0.6, blue: 1.0), Color(red: 0.55, green: 0.35, blue: 0.95)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                            }
                            
                            HStack(spacing: 6) {
                                Text("GAME")
                                    .font(.system(size: 24, weight: .black))
                                    .foregroundColor(.white)
                                Text("HUB")
                                    .font(.system(size: 24, weight: .black))
                                    .foregroundColor(Color(red: 0.55, green: 0.35, blue: 0.95))
                            }
                            
                            Text("Play. Track. Challenge.")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(Color.gray.opacity(0.8))
                        }
                        .padding(.top, 8)
                        
                        // Featured Daily Challenge Dashboard Card (Matching Mockup)
                        ZStack(alignment: .top) {
                            VStack(spacing: 10) {
                                Text("DAILY CHALLENGE")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(dailyManager.isTodayCompleted ? .green : Color.gray.opacity(0.8))
                                    .tracking(1.8)
                                    .padding(.top, 24)
                                
                                Text(dailyManager.isTodayCompleted ? "YOUR DAILY CHALLENGE HAS BEEN COMPLETED!" : challenge.title.uppercased())
                                    .font(.system(size: 18, weight: .black, design: .rounded))
                                    .foregroundColor(dailyManager.isTodayCompleted ? .green : .white)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 12)
                                
                                HStack(spacing: 6) {
                                    Text("\(challenge.gameMode.rawValue.uppercased()) • \(challenge.bonusPoints) PTS BONUS")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(Color.gray.opacity(0.9))
                                }
                                
                                Text(dailyManager.isTodayCompleted ? "Resets in: \(dailyManager.timeUntilResetFormatted)" : "Ends in: \(dailyManager.timeUntilResetFormatted)")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color.gray.opacity(0.7))
                                    .padding(.bottom, 6)
                                
                                // Broad Purple Capsule Action Button
                                NavigationLink(destination: DailyChallengeView()) {
                                    HStack(spacing: 8) {
                                        Text(dailyManager.isTodayCompleted ? "View Completed Challenge" : "Start Now")
                                            .font(.system(size: 15, weight: .bold))
                                        Image(systemName: "arrow.right")
                                            .font(.system(size: 14, weight: .bold))
                                    }
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 13)
                                    .background(
                                        dailyManager.isTodayCompleted
                                        ? LinearGradient(colors: [Color.green, Color.green.opacity(0.8)], startPoint: .leading, endPoint: .trailing)
                                        : LinearGradient(colors: [Color(red: 0.45, green: 0.25, blue: 0.90), Color(red: 0.35, green: 0.15, blue: 0.80)], startPoint: .leading, endPoint: .trailing)
                                    )
                                    .clipShape(Capsule())
                                    .shadow(color: (dailyManager.isTodayCompleted ? Color.green : Color.purple).opacity(0.35), radius: 6)
                                }
                                .padding(.horizontal, 12)
                            }
                            .padding(16)
                            .background(Color(red: 0.08, green: 0.09, blue: 0.19))
                            .cornerRadius(24)
                            .overlay(
                                RoundedRectangle(cornerRadius: 24)
                                    .stroke(dailyManager.isTodayCompleted ? Color.green.opacity(0.4) : Color(red: 0.18, green: 0.18, blue: 0.35), lineWidth: 1)
                            )
                            .padding(.top, 20)
                            
                            // Floating Trophy Badge at top center
                            ZStack {
                                Circle()
                                    .fill(dailyManager.isTodayCompleted ? Color.green : Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .frame(width: 48, height: 48)
                                    .shadow(color: .black.opacity(0.3), radius: 6)
                                
                                Image(systemName: dailyManager.isTodayCompleted ? "checkmark.seal.fill" : "trophy.fill")
                                    .font(.system(size: 20))
                                    .foregroundColor(dailyManager.isTodayCompleted ? .white : .orange)
                            }
                            .offset(y: -2)
                        }
                        .padding(.horizontal)
                        
                        // Game Modes Section Header
                        HStack {
                            Text("GAME MODES")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color.gray.opacity(0.8))
                                .tracking(1.2)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                        
                        // Game Modes List (Matching Mockup)
                        VStack(spacing: 12) {
                            // Tap Frenzy
                            NavigationLink(destination: TapFrenzyView()) {
                                GameModeMockupRow(
                                    title: "Tap Frenzy",
                                    subtitle: "Test your tapping speed",
                                    iconName: "hand.tap.fill",
                                    tileColor: Color(red: 0.95, green: 0.45, blue: 0.20)
                                )
                            }
                            
                            // Light It Up
                            NavigationLink(destination: LightItUpView()) {
                                GameModeMockupRow(
                                    title: "Light It Up",
                                    subtitle: "Light up the board",
                                    iconName: "lightbulb.fill",
                                    tileColor: Color(red: 0.20, green: 0.55, blue: 0.95)
                                )
                            }
                            
                            // Quiz Rush
                            NavigationLink(destination: QuizRushView()) {
                                GameModeMockupRow(
                                    title: "Quiz Rush",
                                    subtitle: "Answer. Score. Win!",
                                    iconName: "pencil.and.outline",
                                    tileColor: Color(red: 0.55, green: 0.35, blue: 0.95)
                                )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 24)
                    }
                }
            }
        }
    }
}

// Game Mode Row Component matching Mockup
struct GameModeMockupRow: View {
    let title: String
    let subtitle: String
    let iconName: String
    let tileColor: Color
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(tileColor)
                    .frame(width: 44, height: 44)
                
                Image(systemName: iconName)
                    .font(.system(size: 20))
                    .foregroundColor(.white)
            }
            
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(Color.gray.opacity(0.8))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color.gray.opacity(0.6))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(red: 0.08, green: 0.09, blue: 0.18))
        .cornerRadius(18)
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color(red: 0.16, green: 0.17, blue: 0.30), lineWidth: 1)
        )
    }
}
