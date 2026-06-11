import SwiftUI
import MapKit

@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}



struct ContentView: View {
    @State private var peopleVM = PeopleViewModel()
    @State private var locationVM = LocationViewModel()

    var body: some View {
        NavigationStack {
            VStack {

  
                Map {
                    Marker("ISS", coordinate: CLLocationCoordinate2D(
                        latitude: locationVM.issLatitude,
                        longitude: locationVM.issLongitude
                    ))
                }
                .mapStyle(.hybrid)
                .frame(height: 250)

            
                Text("Lat: \(locationVM.issLatitude)")
                Text("Lon: \(locationVM.issLongitude)")

                
                List(peopleVM.peoples) { person in
                    VStack(alignment: .leading) {
                        Text(person.name).font(.headline)
                        Text(person.craft).font(.caption)
                    }
                }
                .refreshable {
                    await peopleVM.loadPeople()
    
                }
            }
            .navigationTitle("Astronauts in space \(peopleVM.peoples.count)")
            .task {
                await peopleVM.loadPeople()

                while true {
                    await locationVM.loadISSLocation()
                    try? await Task.sleep(for: .seconds(5))
                }
            }

        }
    }
}

#Preview {
    ContentView()
}


