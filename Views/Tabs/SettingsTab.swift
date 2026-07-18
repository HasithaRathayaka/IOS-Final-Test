import SwiftUI

struct SettingsTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @State private var notificationsEnabled = true
    @State private var challengeTime = Calendar.current.date(from: DateComponents(hour: 8, minute: 0)) ?? Date()
    @State private var showResetConfirmation = false
    @State private var showResetSuccessAlert = false
    
    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: challengeTime)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
    
                Color(red: 0.04, green: 0.05, blue: 0.11).ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        
                        // Header Section
                        VStack(spacing: 4) {
                            Text("SETTINGS")
                                .font(.system(size: 24, weight: .black))
                                .foregroundColor(.white)
                                .tracking(1)
                            
                            Text("Notifications & Reset Engine")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.gray.opacity(0.8))
                        }
                        .padding(.top, 20)
                        .padding(.bottom, 12)
                        
                        // Game Difficulty Selector Card
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Image(systemName: "speedometer")
                                    .foregroundColor(.purple)
                                Text("GAME DIFFICULTY MODE")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.white)
                                    .tracking(0.5)
                            }
                            
                            HStack(spacing: 10) {
                                ForEach(DifficultyMode.allCases) { mode in
                                    Button(action: {
                                        withAnimation(.spring(response: 0.3)) {
                                            statsVM.selectedDifficulty = mode
                                        }
                                    }) {
                                        VStack(spacing: 6) {
                                            HStack(spacing: 4) {
                                                Image(systemName: mode.iconName)
                                                    .font(.system(size: 12))
                                                Text(mode.rawValue)
                                                    .font(.system(size: 14, weight: .bold))
                                            }
                                            .foregroundColor(statsVM.selectedDifficulty == mode ? .white : mode.badgeColor)
                                            
                                            Text(mode == .easy ? "Relaxed" : (mode == .medium ? "Standard" : "Intense"))
                                                .font(.system(size: 10))
                                                .foregroundColor(statsVM.selectedDifficulty == mode ? .white.opacity(0.8) : .gray)
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 12)
                                        .background(
                                            statsVM.selectedDifficulty == mode ? mode.badgeColor : Color(red: 0.12, green: 0.14, blue: 0.22)
                                        )
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(statsVM.selectedDifficulty == mode ? Color.white.opacity(0.3) : Color.clear, lineWidth: 1)
                                        )
                                    }
                                }
                            }
                            
                            Text(statsVM.selectedDifficulty.descriptionText)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                                .padding(.horizontal, 4)
                        }
                        .padding(.all, 16)
                        .background(Color(red: 0.08, green: 0.10, blue: 0.18))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.04), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Toggle Switch Card Container
                        HStack {
                            HStack(spacing: 12) {
                                Image(systemName: "bell")
                                    .font(.system(size: 18))
                                    .foregroundColor(.white)
                                
                                Text("Notifications")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                            }
                            
                            Spacer()
                            
                            Toggle("", isOn: $notificationsEnabled)
                                .labelsHidden()
                                .tint(Color(red: 0.35, green: 0.22, blue: 0.75))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(Color(red: 0.08, green: 0.10, blue: 0.18))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.04), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Challenge Time Picker Card
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Daily Challenge Time Picker")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.white)
                                .padding(.horizontal, 4)
                            
                            DatePicker(
                                "",
                                selection: $challengeTime,
                                displayedComponents: .hourAndMinute
                            )
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                            .colorScheme(.dark)
                        }
                        .padding(.all, 16)
                        .background(Color(red: 0.08, green: 0.10, blue: 0.18))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.04), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Status Readout Display Card
                        HStack(spacing: 16) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.orange.opacity(0.1))
                                    .frame(width: 44, height: 44)
                                
                                Image(systemName: "bell.fill")
                                    .font(.system(size: 18))
                                    .foregroundColor(.orange)
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Daily Challenge")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                                
                                Text("Reminder Schedule")
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                                
                                Text("Time \(formattedTime)")
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                        }
                        .padding(.all, 16)
                        .background(Color(red: 0.08, green: 0.10, blue: 0.18))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.04), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Reset Statistics Command Button
                        Button(action: {
                            showResetConfirmation = true
                        }) {
                            HStack(spacing: 12) {
                                Image(systemName: "trash")
                                    .font(.system(size: 18))
                                
                                Text("Reset All Stats")
                                    .font(.system(size: 16, weight: .medium))
                                
                                Spacer()
                            }
                            .foregroundColor(Color(red: 0.9, green: 0.4, blue: 0.4))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 16)
                            .background(Color(red: 0.20, green: 0.08, blue: 0.08))
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.red.opacity(0.15), lineWidth: 1)
                            )
                        }
                        .padding(.horizontal)
                        .alert("Reset All Performance Logs?", isPresented: $showResetConfirmation) {
                            Button("Reset Everything", role: .destructive) {
                                statsVM.clearAllHistory()
                                DailyChallengeManager.shared.resetCompletion()
                                showResetSuccessAlert = true
                            }
                            Button("Cancel", role: .cancel) {}
                        } message: {
                            Text("This will permanently clear all high scores, match locations, and daily challenge progress. This operation cannot be undone.")
                        }
                        .alert("Stats Reset Successfully", isPresented: $showResetSuccessAlert) {
                            Button("OK", role: .cancel) {}
                        } message: {
                            Text("All match history, high scores, and daily challenge progress have been cleared.")
                        }
                        
                    }
                    .padding(.bottom, 24)
                }
            }
        }
    }
}

