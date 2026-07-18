import SwiftUI
import MapKit

struct MapTab: View {
    @EnvironmentObject var statsVM: StatsVM
    @EnvironmentObject var appSettings: AppSettings
    @Environment(\.colorScheme) var colorScheme
    
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 6.9271, longitude: 79.8612),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    
    var body: some View {
        NavigationStack {
            ZStack {
                appSettings.backgroundColor(for: colorScheme).ignoresSafeArea()
                
                Map(position: $cameraPosition, interactionModes: .all) {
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
}
