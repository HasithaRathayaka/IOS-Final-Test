import SwiftUI

struct DailyChallengeView: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    
    let gameMode: String = "Tap Frenzy"
    let targetGoal: String = "Score 15+ Points"
    let modifier: String = "2x Target Speed"
    
    var body: some View {
        ZStack {
            appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                // Simplified Challenge Details Container
                VStack(spacing: 18) {
                    Image(systemName: "bolt.shield.fill")
                        .font(.system(size: 42))
                        .foregroundColor(.purple)
                        .padding(.bottom, 4)
                    
                    VStack(spacing: 6) {
                        Text("Today's Objective")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                        
                        Text("Complete this daily challenge to boost your performance statistics.")
                            .font(.subheadline)
                            .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 12)
                    }
                    
                    Divider()
                        .background(appSettings.cardBorderColor(for: colorScheme))
                        .padding(.horizontal, 8)
                    
                    VStack(spacing: 12) {
                        HStack {
                            Text("Game Mode")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(gameMode)
                                .fontWeight(.semibold)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                        }
                        
                        HStack {
                            Text("Difficulty")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(appSettings.difficulty.rawValue)
                                .fontWeight(.semibold)
                                .foregroundColor(appSettings.difficulty.color)
                        }
                        
                        HStack {
                            Text("Target Goal")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(targetGoal)
                                .fontWeight(.semibold)
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                        }
                        
                        HStack {
                            Text("Modifier")
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                            Spacer()
                            Text(modifier)
                                .fontWeight(.semibold)
                                .foregroundColor(.yellow)
                        }
                    }
                    .font(.subheadline)
                    .padding(.horizontal, 8)
                }
                .padding(20)
                .background(appSettings.cardBackgroundColor(for: colorScheme))
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                )
                .padding(.horizontal)
                
                Spacer()
                
                NavigationLink(destination: TapFrenzyView()) {
                    HStack {
                        Text("Start Challenge")
                            .font(.headline)
                        Image(systemName: "play.fill")
                            .font(.subheadline)
                    }
                    .foregroundColor(.white)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity)
                    .background(Color.purple)
                    .cornerRadius(14)
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
            }
        }
        .navigationTitle("Daily Challenge")
        .navigationBarTitleDisplayMode(.inline)
    }
}
