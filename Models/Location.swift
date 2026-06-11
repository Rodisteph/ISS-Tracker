

import Foundation

struct ISSLocation: Codable {
    let iss_position: Position
    let timestamp: Int
    
    struct Position: Codable {
        let latitude: String
        let longitude: String
    }
}
