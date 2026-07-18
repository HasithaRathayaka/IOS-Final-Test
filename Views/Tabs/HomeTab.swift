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
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        
                        // Header Bar with User Avatar Badge (Apple Game Center Style)
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Library")
                                    .font(.system(size: 34, weight: .black, design: .default))
                                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                            }
                            
                            Spacer()
                            
                            // User Profile Avatar Badge
                            ZStack(alignment: .topTrailing) {
                                ZStack {
                                    Circle()
                                        .fill(LinearGradient(colors: [Color.pink, Color.purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                                        .frame(width: 44, height: 44)
                                    
                                    Image(systemName: "person.crop.circle.fill")
                                        .font(.system(size: 38))
                                        .foregroundColor(.white.opacity(0.9))
                                }
                                
                                Circle()
                                    .fill(Color.green)
                                    .frame(width: 12, height: 12)
                                    .overlay(
                                        Circle().stroke(appSettings.backgroundColor(for: colorScheme), lineWidth: 2)
                                    )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 12)
                        
                        // Apple Game Center Style Quick Category Rows
                        VStack(spacing: 10) {
                            GameCenterRowCard(
                                title: "Arcade Games",
                                subtitle: "\(GameMode.allCases.count) Mini Games Added",
                                iconName: "gamecontroller.fill",
                                iconGradient: [Color(red: 1.0, green: 0.2, blue: 0.35), Color(red: 0.85, green: 0.1, blue: 0.25)]
                            )
                            
                            NavigationLink(destination: DailyChallengeView()) {
                                GameCenterRowCard(
                                    title: "Daily Events",
                                    subtitle: dailyManager.isTodayCompleted ? "Today's Challenge Completed ✓" : challenge.title,
                                    iconName: "calendar.badge.clock",
                                    iconGradient: [Color(red: 1.0, green: 0.58, blue: 0.0), Color(red: 0.95, green: 0.4, blue: 0.0)]
                                )
                            }
                            
                            NavigationLink(destination: StatsTab()) {
                                GameCenterRowCard(
                                    title: "Achievements & Leaderboard",
                                    subtitle: "\(statsVM.sessions.count) Matches Logged",
                                    iconName: "trophy.fill",
                                    iconGradient: [Color(red: 0.0, green: 0.48, blue: 1.0), Color(red: 0.0, green: 0.35, blue: 0.85)]
                                )
                            }
                        }
                        .padding(.horizontal)
                        
                        // Active Difficulty Quick Bar Card
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                HStack(spacing: 6) {
                                    Image(systemName: "gauge.with.dots.needle.50percent")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(.purple)
                                    Text("DIFFICULTY PREFERENCE")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                        .tracking(1)
                                }
                                
                                Spacer()
                                
                                Text(appSettings.difficulty.rawValue)
                                    .font(.system(size: 11, weight: .bold))
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(appSettings.difficulty.color.opacity(0.15))
                                    .foregroundColor(appSettings.difficulty.color)
                                    .cornerRadius(8)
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
                                        .padding(.vertical, 8)
                                        .background(isSelected ? mode.color : appSettings.cardBackgroundColor(for: colorScheme).opacity(0.6))
                                        .foregroundColor(isSelected ? .white : appSettings.primaryTextColor(for: colorScheme))
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(isSelected ? mode.color : appSettings.cardBorderColor(for: colorScheme), lineWidth: isSelected ? 1.5 : 1)
                                        )
                                    }
                                }
                            }
                        }
                        .padding(14)
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(18)
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // "Your Games" Section Header
                        HStack {
                            Text("Your Games")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                            
                            Spacer()
                            
                            Image(systemName: "line.3.horizontal.decrease.circle")
                                .font(.system(size: 20))
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                        }
                        .padding(.horizontal)
                        .padding(.top, 4)
                        
                        // Vibrant Game Center Gradient Featured Cards (Matching Photo Screen 2)
                        VStack(spacing: 14) {
                            // Tap Frenzy Card (Amber / Gold Gradient)
                            NavigationLink(destination: TapFrenzyView()) {
                                GameCenterGradientCard(
                                    title: "Tap Frenzy",
                                    subtitle: "Reflex reaction speed test",
                                    statusText: "Active Difficulty: \(appSettings.difficulty.rawValue) • \(Int(appSettings.difficulty.tapFrenzyDuration))s Limit",
                                    buttonText: "Play",
                                    iconName: "hand.tap.fill",
                                    gradientColors: [Color(red: 1.0, green: 0.58, blue: 0.0), Color(red: 0.95, green: 0.35, blue: 0.0)],
                                    action: {}
                                )
                            }
                            
                            // Light It Up Card (Royal Violet / Magenta Gradient)
                            NavigationLink(destination: LightItUpView()) {
                                GameCenterGradientCard(
                                    title: "Light It Up",
                                    subtitle: "Illuminated grid pattern challenge",
                                    statusText: "Level progression • \(appSettings.difficulty.rawValue) speed multiplier",
                                    buttonText: "Play",
                                    iconName: "lightbulb.fill",
                                    gradientColors: [Color(red: 0.55, green: 0.15, blue: 0.85), Color(red: 0.3, green: 0.05, blue: 0.55)],
                                    action: {}
                                )
                            }
                            
                            // Quiz Rush Card (Crimson Rose / Ruby Gradient)
                            NavigationLink(destination: QuizRushView()) {
                                GameCenterGradientCard(
                                    title: "Quiz Rush",
                                    subtitle: "Live general knowledge trivia",
                                    statusText: "+\(appSettings.difficulty.quizRushPointsPerQuestion) PTS per answer • \(appSettings.difficulty.rawValue) Mode",
                                    buttonText: "Play",
                                    iconName: "pencil.and.outline",
                                    gradientColors: [Color(red: 0.85, green: 0.1, blue: 0.4), Color(red: 0.5, green: 0.05, blue: 0.3)],
                                    action: {}
                                )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 90) // Extra padding for custom floating tab bar
                    }
                }
            }
        }
    }
}
