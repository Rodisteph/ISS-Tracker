import Foundation

struct LocationService {
    func fetchISSLocation() async throws -> ISSLocation {
        guard let url = URL(string: "http://api.open-notify.org/iss-now.json") else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(ISSLocation.self, from: data)
        return response
    }
}

