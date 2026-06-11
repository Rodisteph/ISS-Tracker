
import Foundation
import Observation

@Observable
@MainActor
class PeopleViewModel {
    
    var isLoading: Bool = false
    var errorMessage: String?
    var peoples: [People] = []
    

        
    
    let service = PeopleService()
    
    func loadPeople() async {
        isLoading = true
        errorMessage = nil
        
        do {
            peoples = try await service.fetchPeople()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    
}
