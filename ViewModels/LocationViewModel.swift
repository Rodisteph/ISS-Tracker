import Foundation
import Observation

@Observable
class LocationViewModel {
    var issLatitude: Double = 0
    var issLongitude: Double = 0
    var isLoading: Bool = false
    var errorMessage: String?
    
    private let service = LocationService()
    
    func loadISSLocation() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let location = try await service.fetchISSLocation()
            issLatitude = Double(location.iss_position.latitude) ?? 0
            issLongitude = Double(location.iss_position.longitude) ?? 0
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}



