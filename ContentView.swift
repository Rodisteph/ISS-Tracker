import SwiftUI
import MapKit

@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}



import SwiftUI
import MapKit

struct ContentView: View {
    @State private var peopleVM = PeopleViewModel()
    @State private var locationVM = LocationViewModel()

    var body: some View {
        NavigationStack {
            Group {
              
                if peopleVM.isLoading {
                    ProgressView("Loading...")

              
                } else if let error = peopleVM.errorMessage {
                    Text("Error: \(error)")

                } else {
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

                       
                        List(peopleVM.peoples.sorted { $0.craft < $1.craft }) { person in
                            VStack(alignment: .leading) {
                                Text(person.name).font(.headline)
                                Text(person.craft).font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        .refreshable {
                            await peopleVM.loadPeople()
                            await locationVM.loadISSLocation()
                        }
                    }
                }
            }
            .navigationTitle("Astronauts in space \(peopleVM.peoples.count)")
            .task {
                await peopleVM.loadPeople()
                await locationVM.loadISSLocation()
            }
        }
    }
}


#Preview {
    ContentView()
}


