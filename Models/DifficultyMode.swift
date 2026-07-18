import Foundation
import SwiftUI

enum DifficultyMode: String, Codable, CaseIterable, Identifiable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
    
    var id: String { rawValue }
    
    var badgeColor: Color {
        switch self {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        }
    }
    
    var iconName: String {
        switch self {
        case .easy: return "leaf.fill"
        case .medium: return "flame.fill"
        case .hard: return "bolt.shield.fill"
        }
    }
    
    var descriptionText: String {
        switch self {
        case .easy: return "Relaxed timers & larger targets"
        case .medium: return "Standard speed & balanced challenge"
        case .hard: return "Fast countdowns & intense precision"
        }
    }
}
