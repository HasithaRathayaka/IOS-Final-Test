import SwiftUI

struct DailyChallengeView: View {
    @Environment(\.dismiss) var dismiss
    
    let gameMode: String = "Tap Frenzy"
    let targetGoal: String = "Score 15+ Points"
    let modifier: String = "2x Target Speed"
    
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.10, blue: 0.13).ignoresSafeArea()
            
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
                            .foregroundColor(.white)
                        
                        Text("Complete this daily challenge to boost your performance statistics.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 12)
                    }
                    
                    Divider()
                        .background(Color.gray.opacity(0.3))
                        .padding(.horizontal, 8)
                    
                    VStack(spacing: 12) {
                        HStack {
                            Text("Game Mode")
                                .foregroundColor(.gray)
                            Spacer()
                            Text(gameMode)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }
                        
                        HStack {
                            Text("Target Goal")
                                .foregroundColor(.gray)
                            Spacer()
                            Text(targetGoal)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }
                        
                        HStack {
                            Text("Modifier")
                                .foregroundColor(.gray)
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
                .background(Color(red: 0.13, green: 0.16, blue: 0.21))
                .cornerRadius(18)
                .padding(.horizontal)
                
                Spacer()
                
                NavigationLink(destination: TapFrenzyView().preferredColorScheme(.dark)) {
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
