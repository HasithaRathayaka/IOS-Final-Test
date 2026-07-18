import Foundation

struct Card: Identifiable, Codable {
    var id = UUID()
    var isLit: Bool = false
    var colorHex: String
}