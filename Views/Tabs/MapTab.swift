import SwiftUI
import MapKit

struct LocationCluster: Identifiable {
    let id: String
    let latitude: Double
    let longitude: Double
    let sessions: [GameSession]
    let highestScore: Int
    let topMode: GameMode
}

struct MapTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @State private var selectedCluster: LocationCluster? = nil
    
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 6.9271, longitude: 79.8612),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    
    private var locationClusters: [LocationCluster] {
        let grouped = Dictionary(grouping: statsVM.sessions) { session in
            String(format: "%.4f,%.4f", session.latitude, session.longitude)
        }
        
        return grouped.compactMap { (key, sessions) -> LocationCluster? in
            guard let first = sessions.first else { return nil }
            let highest = sessions.map { $0.score }.max() ?? 0
            
            let modeCounts = Dictionary(grouping: sessions, by: { $0.mode })
            let topMode = modeCounts.max(by: { $0.value.count < $1.value.count })?.key ?? first.mode
            
            return LocationCluster(
                id: key,
                latitude: first.latitude,
                longitude: first.longitude,
                sessions: sessions.sorted(by: { $0.timestamp > $1.timestamp }),
                highestScore: highest,
                topMode: topMode
            )
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
                
                Map(position: $cameraPosition, interactionModes: .all) {
                    ForEach(locationClusters) { cluster in
                        Annotation(cluster.topMode.rawValue, coordinate: CLLocationCoordinate2D(latitude: cluster.latitude, longitude: cluster.longitude)) {
                            Button(action: {
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                                    selectedCluster = cluster
                                }
                            }) {
                                VStack(spacing: 4) {
                                    ZStack {
                                        Circle()
                                            .fill(gameColor(for: cluster.topMode))
                                            .frame(width: 36, height: 36)
                                            .shadow(color: gameColor(for: cluster.topMode).opacity(0.6), radius: 6)
                                        
                                        Image(systemName: gameIcon(for: cluster.topMode))
                                            .font(.caption)
                                            .foregroundColor(.white)
                                    }
                                    
                                    HStack(spacing: 4) {
                                        Text("\(cluster.sessions.count) match\(cluster.sessions.count > 1 ? "es" : "")")
                                        Text("•")
                                        Text("\(cluster.highestScore) pts max")
                                    }
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.black.opacity(0.85))
                                    .cornerRadius(8)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(gameColor(for: cluster.topMode).opacity(0.6), lineWidth: 1)
                                    )
                                }
                            }
                        }
                    }
                }
                
                // Pop-Up Dashboard Overlay Sheet
                if let cluster = selectedCluster {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                                selectedCluster = nil
                            }
                        }
                    
                    PopUpDashSheet(cluster: cluster, onClose: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            selectedCluster = nil
                        }
                    })
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .zIndex(10)
                }
            }
            .navigationTitle("Match Map")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                statsVM.loadSessions()
                updateCameraToLatestSession()
            }
        }
    }
    
    private func updateCameraToLatestSession() {
        if let latest = statsVM.sessions.first {
            cameraPosition = .region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: latest.latitude, longitude: latest.longitude),
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            )
        }
    }
    
    private func gameColor(for mode: GameMode) -> Color {
        switch mode {
        case .tapFrenzy: return .orange
        case .lightItUp: return .blue
        case .quizRush: return .purple
        }
    }
    
    private func gameIcon(for mode: GameMode) -> String {
        switch mode {
        case .tapFrenzy: return "hand.tap.fill"
        case .lightItUp: return "lightbulb.fill"
        case .quizRush: return "pencil.and.outline"
        }
    }
}

// Pop Up Dashboard Component
struct PopUpDashSheet: View {
    let cluster: LocationCluster
    let onClose: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            // Drag handle
            Capsule()
                .fill(Color.gray.opacity(0.5))
                .frame(width: 36, height: 5)
                .padding(.top, 12)
            
            // Location Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Image(systemName: "mappin.circle.fill")
                            .foregroundColor(.purple)
                            .font(.title2)
                        Text("Location Dashboard")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    Text(String(format: "Location: %.4f° N, %.4f° E", cluster.latitude, cluster.longitude))
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            .padding(.horizontal)
            
            // Summary Badges
            HStack(spacing: 12) {
                ScoreBadge(title: "MATCHES", value: "\(cluster.sessions.count)", color: .blue)
                ScoreBadge(title: "LOCATION BEST", value: "\(cluster.highestScore) pts", color: .yellow)
                ScoreBadge(title: "TOP MODE", value: cluster.topMode.rawValue, color: gameColor(for: cluster.topMode))
            }
            .padding(.horizontal)
            
            Divider()
                .background(Color.gray.opacity(0.3))
                .padding(.horizontal)
            
            // Match History Header
            HStack {
                Text("LOCATION MATCH HISTORY")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.gray)
                    .tracking(1)
                Spacer()
            }
            .padding(.horizontal)
            
            // History Item List
            ScrollView(showsIndicators: true) {
                VStack(spacing: 10) {
                    ForEach(cluster.sessions) { session in
                        HStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(gameColor(for: session.mode).opacity(0.2))
                                    .frame(width: 42, height: 42)
                                Image(systemName: gameIcon(for: session.mode))
                                    .font(.subheadline)
                                    .foregroundColor(gameColor(for: session.mode))
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(session.mode.rawValue)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text(session.timestamp.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 2) {
                                Text("\(session.score)")
                                    .font(.title3)
                                    .fontWeight(.black)
                                    .foregroundColor(.white)
                                Text("PTS")
                                    .font(.system(size: 9, weight: .bold))
                                    .foregroundColor(gameColor(for: session.mode))
                            }
                        }
                        .padding(14)
                        .background(Color(red: 0.14, green: 0.16, blue: 0.22))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.04), lineWidth: 1)
                        )
                    }
                }
                .padding(.horizontal)
            }
            .frame(maxHeight: 280)
        }
        .padding(.bottom, 24)
        .background(Color(red: 0.10, green: 0.12, blue: 0.17))
        .cornerRadius(28)
        .shadow(color: .black.opacity(0.6), radius: 20, x: 0, y: -5)
        .padding(.horizontal, 8)
        .padding(.bottom, 8)
    }
    
    private func gameColor(for mode: GameMode) -> Color {
        switch mode {
        case .tapFrenzy: return .orange
        case .lightItUp: return .blue
        case .quizRush: return .purple
        }
    }
    
    private func gameIcon(for mode: GameMode) -> String {
        switch mode {
        case .tapFrenzy: return "hand.tap.fill"
        case .lightItUp: return "lightbulb.fill"
        case .quizRush: return "pencil.and.outline"
        }
    }
}

