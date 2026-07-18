import Foundation
import SwiftUI
import Combine

enum DifficultyMode: String, CaseIterable, Codable, Identifiable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .easy: return "leaf.fill"
        case .medium: return "flame.fill"
        case .hard: return "bolt.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        }
    }
    
    var description: String {
        switch self {
        case .easy: return "Relaxed speed & extra reaction time."
        case .medium: return "Balanced default speed & standard scoring."
        case .hard: return "Fast frenzy timers for expert players."
        }
    }
    
    var tapFrenzyDuration: Double {
        switch self {
        case .easy: return 15.0
        case .medium: return 10.0
        case .hard: return 7.0
        }
    }
    
    var tapFrenzyRelocateInterval: Int {
        switch self {
        case .easy: return 20 // Relocates every 2.0s
        case .medium: return 15 // Relocates every 1.5s
        case .hard: return 8 // Relocates every 0.8s
        }
    }
    
    var lightItUpIntervalMultiplier: Double {
        switch self {
        case .easy: return 1.5
        case .medium: return 1.0
        case .hard: return 0.6
        }
    }
    
    var quizRushPointsPerQuestion: Int {
        switch self {
        case .easy: return 15
        case .medium: return 10
        case .hard: return 5
        }
    }
}

enum ThemeMode: String, CaseIterable, Codable, Identifiable {
    case dark = "Dark"
    case light = "Light"
    case system = "System"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .dark: return "moon.stars.fill"
        case .light: return "sun.max.fill"
        case .system: return "gearshape.circle.fill"
        }
    }
    
    var colorScheme: ColorScheme? {
        switch self {
        case .dark: return .dark
        case .light: return .light
        case .system: return nil
        }
    }
}

class AppSettings: ObservableObject {
    @AppStorage("app_difficulty") var difficultyRaw: String = DifficultyMode.medium.rawValue {
        willSet { objectWillChange.send() }
    }
    
    @AppStorage("app_theme") var themeRaw: String = ThemeMode.dark.rawValue {
        willSet { objectWillChange.send() }
    }
    
    var difficulty: DifficultyMode {
        get { DifficultyMode(rawValue: difficultyRaw) ?? .medium }
        set { difficultyRaw = newValue.rawValue }
    }
    
    var theme: ThemeMode {
        get { ThemeMode(rawValue: themeRaw) ?? .dark }
        set { themeRaw = newValue.rawValue }
    }
    
    // UI Theme Dynamic Colors
    func backgroundColor(for colorScheme: ColorScheme) -> Color {
        switch theme {
        case .dark:
            return Color(red: 0.05, green: 0.06, blue: 0.12)
        case .light:
            return Color(red: 0.95, green: 0.96, blue: 0.98)
        case .system:
            return colorScheme == .dark ? Color(red: 0.05, green: 0.06, blue: 0.12) : Color(red: 0.95, green: 0.96, blue: 0.98)
        }
    }
    
    func cardBackgroundColor(for colorScheme: ColorScheme) -> Color {
        switch theme {
        case .dark:
            return Color(red: 0.10, green: 0.12, blue: 0.20)
        case .light:
            return Color.white
        case .system:
            return colorScheme == .dark ? Color(red: 0.10, green: 0.12, blue: 0.20) : Color.white
        }
    }
    
    func cardBorderColor(for colorScheme: ColorScheme) -> Color {
        switch theme {
        case .dark:
            return Color.white.opacity(0.08)
        case .light:
            return Color.black.opacity(0.07)
        case .system:
            return colorScheme == .dark ? Color.white.opacity(0.08) : Color.black.opacity(0.07)
        }
    }
    
    func primaryTextColor(for colorScheme: ColorScheme) -> Color {
        switch theme {
        case .dark:
            return .white
        case .light:
            return Color(red: 0.1, green: 0.12, blue: 0.18)
        case .system:
            return colorScheme == .dark ? .white : Color(red: 0.1, green: 0.12, blue: 0.18)
        }
    }
    
    func secondaryTextColor(for colorScheme: ColorScheme) -> Color {
        switch theme {
        case .dark:
            return Color.gray.opacity(0.8)
        case .light:
            return Color(red: 0.45, green: 0.48, blue: 0.55)
        case .system:
            return colorScheme == .dark ? Color.gray.opacity(0.8) : Color(red: 0.45, green: 0.48, blue: 0.55)
        }
    }
}
