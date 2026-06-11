
import Foundation

private struct AstrosResponse: Codable {
    let people: [People]
}

struct PeopleService {
    
    func fetchPeople() async throws -> [People] {
        guard let url = URL(string: "http://api.open-notify.org/astros.json") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(AstrosResponse.self, from: data)
        return response.people
    }
}

