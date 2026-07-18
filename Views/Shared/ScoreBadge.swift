import SwiftUI

struct ScoreBadge: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 4) {
            Text(title).font(.caption2).foregroundColor(.gray).bold()
            Text(value).font(.title3).bold().foregroundColor(color)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color(red: 0.16, green: 0.18, blue: 0.22))
        .cornerRadius(10)
    }
}
