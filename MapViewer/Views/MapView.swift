import SwiftUI
import MapKit

struct MapView: View {
    private var userViewModel = UserViewModel.shared
    private var locationManager: LocationManager = .shared
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 45.514416, longitude: -73.533726),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
    )
    
    @State private var userSelected: UserMap?
    
    var body: some View {
        NavigationView {
            VStack {
                // La carte
                Map(position: $cameraPosition) {
                    ForEach(userViewModel.users) { user in
                        Annotation(user.name, coordinate: user.location) {
                            VStack {
                                Image(systemName: user.avatar)
                                    .resizable()
                                    .frame(width: 32, height: 32)
                                Text(user.email)
                                    .font(.caption)
                            }
                        }
                    }
                }
                .frame(height: 300)
                
                // La liste
                List {
                    ForEach(userViewModel.users) { user in
                        HStack {
                            Image(systemName: user.avatar)
                                .resizable()
                                .frame(width: 32, height: 32)
                            VStack(alignment: .leading) {
                                Text(user.name)
                                    .font(.headline)
                                Text(user.email)
                                    .font(.caption)
                            }
                        }
                        .onTapGesture {
                            userSelected = user
                            // Recentrer la caméra
                            cameraPosition = .region(
                                MKCoordinateRegion(
                                    center: user.location,
                                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                                )
                            )
                        }
                    }
                }
            }
            .navigationTitle("Map & Users")
            .sheet(item: $userSelected) { user in
                UserDetails(user: user)
            }
            .onAppear {
                if let coordinate=locationManager.location {
                   cameraPosition = .region(
                        MKCoordinateRegion(
                            center: coordinate,
                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                        )
                    )
                }
            }
        }
    }
}

#Preview {
    MapView()
}
