
import Foundation


struct People: Identifiable, Codable {
    let name: String
    let craft: String
    var id: String { name }
}
