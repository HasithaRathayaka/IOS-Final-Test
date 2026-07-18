import SwiftUI
import MapKit

struct MapTab: View {
    @EnvironmentObject var statsVM: StatsVM
    
    // Tracks the current active visible region
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 6.9271, longitude: 79.8612), // Center focus (Colombo)
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05) // Corrected parameter labels
        )
    )
    
    var body: some View {
        NavigationStack {
            ZStack {
        
                Color(red: 0.08, green: 0.1, blue: 0.13).ignoresSafeArea()
                
                // gesture controls for zoom and pan
                Map(position: $cameraPosition, interactionModes: .all) {
                    // Automatically places pins for all recorded match locations
                    ForEach(statsVM.sessions) { session in
                        Annotation(session.mode.rawValue, coordinate: CLLocationCoordinate2D(latitude: session.latitude, longitude: session.longitude)) {
                            VStack(spacing: 4) {
                                Image(systemName: "gamecontroller.fill")
                                    .font(.caption)
                                    .padding(6)
                                    .background(gameColor(for: session.mode))
                                    .foregroundColor(.white)
                                    .clipShape(Circle())
                                    .shadow(radius: 4)
                                
                                Text("\(session.score) pts")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.black.opacity(0.75))
                                    .cornerRadius(4)
                            }
                        }
                    }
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
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01) // Corrected parameter labels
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
}
