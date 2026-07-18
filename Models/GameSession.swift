import Foundation

struct GameSession: Identifiable, Codable {
    var id = UUID()
    var mode: GameMode
    var score: Int
    var timestamp: Date
    var latitude: Double
    var longitude: Double
    var difficulty: DifficultyMode = .medium
    
    enum CodingKeys: String, CodingKey {
        case id, mode, score, timestamp, latitude, longitude, difficulty
    }
    
    init(id: UUID = UUID(), mode: GameMode, score: Int, timestamp: Date, latitude: Double, longitude: Double, difficulty: DifficultyMode = .medium) {
        self.id = id
        self.mode = mode
        self.score = score
        self.timestamp = timestamp
        self.latitude = latitude
        self.longitude = longitude
        self.difficulty = difficulty
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = (try? container.decode(UUID.self, forKey: .id)) ?? UUID()
        self.mode = try container.decode(GameMode.self, forKey: .mode)
        self.score = try container.decode(Int.self, forKey: .score)
        self.timestamp = try container.decode(Date.self, forKey: .timestamp)
        self.latitude = try container.decode(Double.self, forKey: .latitude)
        self.longitude = try container.decode(Double.self, forKey: .longitude)
        self.difficulty = (try? container.decode(DifficultyMode.self, forKey: .difficulty)) ?? .medium
    }
}
