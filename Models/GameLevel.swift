import Foundation

struct GameLevel: Identifiable, Codable {
    var id = UUID()
    var levelNumber: Int
    var gridCount: Int
    var timeInterval: Double
    var scoreThreshold: Int
}