import SwiftUI

struct SettingsTab: View {
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    @State private var notificationsEnabled = true
    @State private var challengeTime = Calendar.current.date(from: DateComponents(hour: 8, minute: 0)) ?? Date()
    @State private var showResetConfirmation = false
    
    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: challengeTime)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        
                        // Header Section
                        VStack(spacing: 4) {
                            Text("SETTINGS")
                                .font(.system(size: 24, weight: .black))
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                .tracking(1)
                            
                            Text("Customize Difficulty, Theme & Notifications")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                        }
                        .padding(.top, 20)
                        .padding(.bottom, 8)
                        
                        // Difficulty Mode Selector Card
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Image(systemName: "gauge.with.dots.needle.50percent")
                                    .font(.system(size: 18))
                                    .foregroundColor(.purple)
                                
                                Text("Game Difficulty Mode")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                
                                Spacer()
                                
                                Text(appSettings.difficulty.rawValue)
                                    .font(.system(size: 12, weight: .bold))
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
                                        HStack(spacing: 6) {
                                            Image(systemName: mode.icon)
                                                .font(.system(size: 14))
                                            Text(mode.rawValue)
                                                .font(.system(size: 14, weight: .bold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(isSelected ? mode.color : appSettings.cardBackgroundColor(for: colorScheme).opacity(0.6))
                                        .foregroundColor(isSelected ? .white : appSettings.primaryTextColor(for: colorScheme))
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(isSelected ? mode.color : appSettings.cardBorderColor(for: colorScheme), lineWidth: isSelected ? 2 : 1)
                                        )
                                    }
                                }
                            }
                            
                            Text(appSettings.difficulty.description)
                                .font(.system(size: 12))
                                .foregroundColor(appSettings.secondaryTextColor(for: colorScheme))
                                .padding(.top, 2)
                        }
                        .padding(16)
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // UI Theme Selection Card
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Image(systemName: "circle.righthalf.filled")
                                    .font(.system(size: 18))
                                    .foregroundColor(.blue)
                                
                                Text("UI Theme Selection")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                
                                Spacer()
                            }
                            
                            HStack(spacing: 8) {
                                ForEach(ThemeMode.allCases) { theme in
                                    let isSelected = appSettings.theme == theme
                                    
                                    Button(action: {
                                        withAnimation(.easeInOut(duration: 0.25)) {
                                            appSettings.theme = theme
                                        }
                                    }) {
                                        HStack(spacing: 6) {
                                            Image(systemName: theme.icon)
                                                .font(.system(size: 14))
                                            Text(theme.rawValue)
                                                .font(.system(size: 14, weight: .bold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(isSelected ? Color.purple : appSettings.cardBackgroundColor(for: colorScheme).opacity(0.6))
                                        .foregroundColor(isSelected ? .white : appSettings.primaryTextColor(for: colorScheme))
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(isSelected ? Color.purple : appSettings.cardBorderColor(for: colorScheme), lineWidth: isSelected ? 2 : 1)
                                        )
                                    }
                                }
                            }
                        }
                        .padding(16)
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Notifications Toggle Card
                        HStack {
                            HStack(spacing: 12) {
                                Image(systemName: "bell.fill")
                                    .font(.system(size: 18))
                                    .foregroundColor(.orange)
                                
                                Text("Notifications")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                            }
                            
                            Spacer()
                            
                            Toggle("", isOn: $notificationsEnabled)
                                .labelsHidden()
                                .tint(.purple)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Daily Challenge Time Picker Card
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Daily Challenge Time")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(appSettings.primaryTextColor(for: colorScheme))
                                .padding(.horizontal, 4)
                            
                            DatePicker(
                                "",
                                selection: $challengeTime,
                                displayedComponents: .hourAndMinute
                            )
                            .datePickerStyle(.wheel)
                            .labelsHidden()
                            .frame(maxWidth: .infinity)
                        }
                        .padding(16)
                        .background(appSettings.cardBackgroundColor(for: colorScheme))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(appSettings.cardBorderColor(for: colorScheme), lineWidth: 1)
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
                                    .font(.system(size: 16, weight: .semibold))
                                
                                Spacer()
                            }
                            .foregroundColor(Color.red)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 16)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.red.opacity(0.25), lineWidth: 1)
                            )
                        }
                        .padding(.horizontal)
                        .alert("Reset All Performance Logs?", isPresented: $showResetConfirmation) {
                            Button("Reset Everything", role: .destructive) {
                                UserDefaults.standard.removeObject(forKey: "saved_sessions")
                                UserDefaults.standard.removeObject(forKey: "highScores")
                            }
                            Button("Cancel", role: .cancel) {}
                        } message: {
                            Text("This will permanently clear all high scores and local database logs.")
                        }
                        
                    }
                    .padding(.bottom, 24)
                }
            }
        }
    }
}
