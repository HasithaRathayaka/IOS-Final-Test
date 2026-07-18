import SwiftUI

struct LeaderboardEntry: Identifiable {
    let id = UUID()
    let rank: Int
    let name: String
    let subtitle: String
    let score: Int
    let avatarIcon: String
    let avatarGradient: [Color]
    let isUser: Bool
}

struct ResultView: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    let gameName: String
    let score: Int
    let accentColor: Color
    let onDismiss: () -> Void
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: Date())
    }
    
    private var simulatedLeaderboard: [LeaderboardEntry] {
        let userEntry = LeaderboardEntry(
            rank: 1,
            name: "You",
            subtitle: "Fox Warrior",
            score: max(score, 1800),
            avatarIcon: "person.crop.circle.fill",
            avatarGradient: [Color.pink, Color.purple],
            isUser: true
        )
        let secondEntry = LeaderboardEntry(
            rank: 2,
            name: "James O.",
            subtitle: "LumeraRose",
            score: max(1300, Int(Double(userEntry.score) * 0.75)),
            avatarIcon: "face.smiling.fill",
            avatarGradient: [Color.blue, Color.cyan],
            isUser: false
        )
        let thirdEntry = LeaderboardEntry(
            rank: 3,
            name: "Jenny C.",
            subtitle: "SharkyTack",
            score: max(1230, Int(Double(userEntry.score) * 0.65)),
            avatarIcon: "sparkles",
            avatarGradient: [Color.orange, Color.red],
            isUser: false
        )
        return [userEntry, secondEntry, thirdEntry]
    }
    
    var body: some View {
        ZStack {
            // Festive Deep Royal Navy Background with Celebration Accents
            LinearGradient(
                colors: [Color(red: 0.12, green: 0.14, blue: 0.38), Color(red: 0.05, green: 0.07, blue: 0.20)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // Celebration Confetti Accents
            VStack {
                HStack {
                    Circle().fill(Color.purple.opacity(0.3)).frame(width: 8, height: 8)
                    Spacer()
                    Rectangle().fill(Color.pink.opacity(0.4)).frame(width: 10, height: 6).rotationEffect(.degrees(25))
                    Spacer()
                    Circle().fill(Color.cyan.opacity(0.3)).frame(width: 6, height: 6)
                }
                .padding(.horizontal, 40)
                .padding(.top, 60)
                Spacer()
            }
            .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Top Navigation Header Controls
                    HStack {
                        Button(action: onDismiss) {
                            ZStack {
                                Circle()
                                    .fill(Color.white.opacity(0.15))
                                    .frame(width: 36, height: 36)
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        Spacer()
                        
                        Button(action: {}) {
                            ZStack {
                                Circle()
                                    .fill(Color.white.opacity(0.15))
                                    .frame(width: 36, height: 36)
                                Image(systemName: "ellipsis")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    
                    // Central Winner Avatar Badge (Matching Screen 3)
                    VStack(spacing: 14) {
                        ZStack(alignment: .topLeading) {
                            // Avatar Outer Glow & Circle
                            ZStack {
                                Circle()
                                    .fill(Color.green.opacity(0.85))
                                    .frame(width: 108, height: 108)
                                    .shadow(color: .green.opacity(0.4), radius: 12)
                                
                                Image(systemName: "person.crop.circle.fill")
                                    .font(.system(size: 96))
                                    .foregroundColor(.white)
                            }
                            
                            // 1ST Rank Tag
                            Text("1ST")
                                .font(.system(size: 20, weight: .black))
                                .foregroundColor(.white)
                                .offset(x: -16, y: 32)
                        }
                        .padding(.top, 8)
                        
                        VStack(spacing: 4) {
                            HStack(spacing: 6) {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(.yellow)
                                Text(gameName)
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            
                            Text("You are the winner!")
                                .font(.system(size: 26, weight: .black, design: .rounded))
                                .foregroundColor(.white)
                            
                            Text("\(gameName) • \(formattedDate)")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.white.opacity(0.7))
                        }
                    }
                    
                    // High-Contrast White Capsule Rematch / Exit Button (Matching Screen 3)
                    Button(action: onDismiss) {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.clockwise")
                                .font(.system(size: 14, weight: .bold))
                            Text("Rematch & Exit")
                                .font(.system(size: 16, weight: .bold))
                        }
                        .foregroundColor(.black)
                        .padding(.vertical, 14)
                        .padding(.horizontal, 36)
                        .background(Color.white)
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.2), radius: 8)
                    }
                    .padding(.top, 4)
                    
                    // Clean Ranked Leaderboard Section (Matching Screen 3)
                    VStack(alignment: .leading, spacing: 12) {
                        Text("LEADERBOARD STANDINGS")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.white.opacity(0.6))
                            .tracking(1.5)
                            .padding(.horizontal, 4)
                        
                        VStack(spacing: 10) {
                            ForEach(simulatedLeaderboard) { entry in
                                HStack(spacing: 16) {
                                    // Rank Number
                                    Text("\(entry.rank)")
                                        .font(.system(size: 18, weight: .black))
                                        .foregroundColor(entry.rank == 1 ? .white : .white.opacity(0.7))
                                        .frame(width: 24)
                                    
                                    // Avatar Badge
                                    ZStack {
                                        Circle()
                                            .fill(LinearGradient(colors: entry.avatarGradient, startPoint: .topLeading, endPoint: .bottomTrailing))
                                            .frame(width: 42, height: 42)
                                        
                                        Image(systemName: entry.avatarIcon)
                                            .font(.system(size: 24))
                                            .foregroundColor(.white)
                                    }
                                    
                                    // Player Info
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(entry.subtitle)
                                            .font(.system(size: 11, weight: .semibold))
                                            .foregroundColor(.white.opacity(0.6))
                                        
                                        Text(entry.name)
                                            .font(.system(size: 15, weight: .bold))
                                            .foregroundColor(.white)
                                    }
                                    
                                    Spacer()
                                    
                                    // Score Tally
                                    VStack(alignment: .trailing, spacing: 2) {
                                        HStack(spacing: 4) {
                                            Circle().fill(Color.white.opacity(0.8)).frame(width: 6, height: 6)
                                            Circle().fill(Color.white.opacity(0.8)).frame(width: 6, height: 6)
                                        }
                                        Text("\(entry.score.formatted())")
                                            .font(.system(size: 15, weight: .bold, design: .monospaced))
                                            .foregroundColor(.white)
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(entry.isUser ? Color.white.opacity(0.18) : Color.white.opacity(0.08))
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(entry.isUser ? Color.white.opacity(0.3) : Color.white.opacity(0.05), lineWidth: 1)
                                )
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}
