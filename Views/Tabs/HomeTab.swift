import SwiftUI

struct HomeTab: View {
    @EnvironmentObject var statsVM: StatsVM
    
    var body: some View {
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
                    VStack(spacing: 14) {
                
                        // Header Section
                        VStack(spacing: 4) {
                            Image(systemName: "gamecontroller.fill")
                                .font(.system(size: 24))
                                .foregroundStyle(
                                    LinearGradient(colors: [Color.blue, Color.purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                                )
                                .shadow(color: .purple.opacity(0.5), radius: 8)
                            
                            HStack(spacing: 6) {
                                Text("GAME")
                                    .font(.system(size: 22, weight: .black))
                                    .foregroundColor(.white)
                                Text("HUB")
                                    .font(.system(size: 22, weight: .black))
                                    .foregroundColor(Color(red: 0.45, green: 0.35, blue: 0.9))
                            }
                            
                            Text("Play. Track. Challenge.")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.gray.opacity(0.8))
                        }
                        .padding(.top, 4)
                        
                        // Daily Challenge Dashboard Card
                        ZStack(alignment: .top) {
                            
                            VStack(spacing: 8) {
                                Text("DAILY CHALLENGE")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.gray)
                                    .tracking(1.5)
                                    .padding(.top, 16)
                                
                                Text("YOUR DAILY CHALLENGE")
                                    .font(.system(size: 18, weight: .black, design: .rounded))
                                    .foregroundColor(.white)
                                
                                HStack(spacing: 10) {
                                    Text("Tap Frenzy • 100 PTS BONUS")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(.gray)
                                    
                                    Text("Ends: 24:00h")
                                        .font(.system(size: 11))
                                        .foregroundColor(.gray.opacity(0.7))
                                }
                                .padding(.bottom, 2)
                                
                                // Action Button
                                NavigationLink(destination: DailyChallengeView().preferredColorScheme(.dark)) {
                                    HStack(spacing: 6) {
                                        Text("Start Now")
                                            .font(.system(size: 14, weight: .bold))
                                        Image(systemName: "arrow.right")
                                            .font(.system(size: 12, weight: .bold))
                                    }
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .cornerRadius(18)
                                }
                            }
                            .padding(14)
                            .background(Color(red: 0.08, green: 0.10, blue: 0.20))
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white.opacity(0.05), lineWidth: 1)
                            )
                            .padding(.top, 16)
                            
                            // Floating Trophy Badge
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.35, green: 0.22, blue: 0.75))
                                    .frame(width: 42, height: 42)
                                    .shadow(color: .black.opacity(0.3), radius: 4)
                                
                                Image(systemName: "trophy.fill")
                                    .font(.system(size: 16))
                                    .foregroundColor(.orange)
                            }
                            .offset(y: -2)
                        }
                        .padding(.horizontal)
                        
                        // Section Header
                        HStack {
                            Text("GAME MODES")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.gray)
                                .tracking(1)
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 2)
                        
                        // Game Modes List
                        VStack(spacing: 10) {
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
                    .padding(.bottom, 16)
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
        HStack(spacing: 14) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white.opacity(0.02))
                    .frame(width: 42, height: 42)
                
                Image(systemName: iconName)
                    .font(.system(size: 18))
                    .foregroundColor(iconColor)
            }
            
            // Text
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.gray.opacity(0.5))
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 14)
        .background(Color(red: 0.06, green: 0.08, blue: 0.15))
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.white.opacity(0.03), lineWidth: 1)
        )
    }
}

