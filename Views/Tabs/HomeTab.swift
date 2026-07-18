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
                appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()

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
                    VStack(spacing: 16) {
                
                        // Header Section
                        VStack(spacing: 4) {
                            Image(systemName: "gamecontroller.fill")
                                .font(.system(size: 24))
                                .foregroundStyle(
                                    LinearGradient(colors: [Color.blue, Color.purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                                )
                                .shadow(color: .purple.opacity(0.4), radius: 8)
                            
                            HStack(spacing: 6) {
                                Text("GAME")
                                    .font(.system(size: 22, weight: .black))
                                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                Text("HUB")
                                    .font(.system(size: 22, weight: .black))
                                    .foregroundColor(Color(red: 0.45, green: 0.35, blue: 0.9))
                            }
                            
                            Text("Play. Track. Challenge.")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                        }
                        .padding(.top, 4)
                        
                        // Active Difficulty Quick Bar
                        VStack(spacing: 8) {
                            HStack {
                                HStack(spacing: 6) {
                                    Image(systemName: "gauge.with.dots.needle.50percent")
                                        .font(.system(size: 13, weight: .semibold))
                                        .foregroundColor(.purple)
                                    Text("DIFFICULTY MODE")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                        .tracking(1)
                                }
                                
                                Spacer()
                                
                                Text(appSettings.difficulty.rawValue)
                                    .font(.system(size: 11, weight: .bold))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(appSettings.difficulty.color.opacity(0.15))
                                    .foregroundColor(appSettings.difficulty.color)
                                    .cornerRadius(6)
                            }
                            
                            HStack(spacing: 8) {
                                ForEach(DifficultyMode.allCases) { mode in
                                    let isSelected = appSettings.difficulty == mode
                                    
                                    Button(action: {
                                        withAnimation(.spring(response: 0.3)) {
                                            appSettings.difficulty = mode
                                        }
                                    }) {
                                        HStack(spacing: 4) {
                                            Image(systemName: mode.icon)
                                                .font(.system(size: 11))
                                            Text(mode.rawValue)
                                                .font(.system(size: 12, weight: .bold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 7)
                                        .background(isSelected ? mode.color : appSettings.cardBackgroundColor(for: colorScheme).opacity(0.5))
                                        .foregroundColor(isSelected ? .white : appSettings.primaryTextColor(for: colorScheme))
                                        .cornerRadius(10)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(isSelected ? mode.color : appSettings.cardBorderColor(for: colorScheme), lineWidth: isSelected ? 1.5 : 1)
                                        )
                                    }
                                }
                            }
                        }
                        .padding(12)
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Daily Challenge Dashboard Card
                        ZStack(alignment: .top) {
                            VStack(spacing: 8) {
                                Text(dailyManager.isTodayCompleted ? "CHALLENGE COMPLETED" : "TODAY'S DAILY CHALLENGE")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(dailyManager.isTodayCompleted ? .green : appSettings.secondaryTextColor(for: colorScheme))
                                    .tracking(1.5)
                                    .padding(.top, 16)
                                
                                Text(dailyManager.isTodayCompleted ? "YOUR DAILY CHALLENGE HAS BEEN COMPLETED!" : challenge.title.uppercased())
                                    .font(.system(size: 16, weight: .black, design: .rounded))
                                    .foregroundColor(dailyManager.isTodayCompleted ? .green : appSettings.primaryTextColor(for: colorScheme))
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 8)
                                
                                HStack(spacing: 10) {
                                    Text(dailyManager.isTodayCompleted ? "Bonus Awarded: +\(challenge.bonusPoints) PTS" : "\(challenge.gameMode.rawValue) • \(challenge.objective)")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                    
                                    Text("Resets in: \(dailyManager.timeUntilResetFormatted)")
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(.orange)
                                }
                                .padding(.bottom, 2)
                                
                                // Action Button
                                NavigationLink(destination: DailyChallengeView()) {
                                    HStack(spacing: 6) {
                                        if dailyManager.isTodayCompleted {
                                            Image(systemName: "checkmark.circle.fill")
                                                .font(.system(size: 13, weight: .bold))
                                            Text("View Completed Challenge")
                                                .font(.system(size: 14, weight: .bold))
                                        } else {
                                            Text("Start Challenge")
                                                .font(.system(size: 14, weight: .bold))
                                            Image(systemName: "arrow.right")
                                                .font(.system(size: 12, weight: .bold))
                                        }
                                    }
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(dailyManager.isTodayCompleted ? Color.green : Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .cornerRadius(18)
                                }
                            }
                            .padding(14)
                            .background(dailyManager.isTodayCompleted ? Color.green.opacity(0.08) : appSettings.cardBackgroundColor(for: colorScheme))
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(dailyManager.isTodayCompleted ? Color.green.opacity(0.4) : appSettings.cardBorderColor(for: colorScheme), lineWidth: dailyManager.isTodayCompleted ? 1.5 : 1)
                            )
                            .padding(.top, 16)
                            
                            // Floating Trophy / Checkmark Badge
                            ZStack {
                                Circle()
                                    .fill(dailyManager.isTodayCompleted ? Color.green : Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .frame(width: 42, height: 42)
                                    .shadow(color: .black.opacity(0.2), radius: 4)
                                
                                Image(systemName: dailyManager.isTodayCompleted ? "checkmark.seal.fill" : "trophy.fill")
                                    .font(.system(size: 16))
                                    .foregroundColor(dailyManager.isTodayCompleted ? .white : .orange)
                            }
                            .offset(y: -2)
                        }
                        .padding(.horizontal)
                        
                        // Section Header
                        HStack {
                            Text("GAME MODES")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                .tracking(1)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 2)
                        
                        // Game Modes List
                        VStack(spacing: 10) {
                            // Tap Frenzy
                            NavigationLink(destination: TapFrenzyView()) {
                                VisualGameCard(
                                    title: "Tap Frenzy",
                                    subtitle: "Test your tapping speed (\(appSettings.difficulty.rawValue))",
                                    iconName: "hand.tap.fill",
                                    iconColor: .orange
                                )
                            }
                            
                            // Light It Up
                            NavigationLink(destination: LightItUpView()) {
                                VisualGameCard(
                                    title: "Light It Up",
                                    subtitle: "Light up the board (\(appSettings.difficulty.rawValue))",
                                    iconName: "lightbulb.fill",
                                    iconColor: .blue
                                )
                            }
                            
                            // Quiz Rush
                            NavigationLink(destination: QuizRushView()) {
                                VisualGameCard(
                                    title: "Quiz Rush",
                                    subtitle: "Answer. Score. Win! (\(appSettings.difficulty.rawValue))",
                                    iconName: "pencil.and.outline",
                                    iconColor: .purple
                                )
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 16)
                }
            }
        }
    }
}

// Game Card Sub-Component
struct VisualGameCard: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    let title: String
    let subtitle: String
    let iconName: String
    let iconColor: Color
    
    var body: some View {
        HStack(spacing: 14) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(iconColor.opacity(0.15))
                    .frame(width: 42, height: 42)
                
                Image(systemName: iconName)
                    .font(.system(size: 18))
                    .foregroundColor(iconColor)
            }
            
            // Text
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme).opacity(0.5))
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 14)
        .background(appSettings.cardBackgroundColor(for: colorScheme))
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
        )
    }
}
