import Combine
import Foundation

class SignupViewmodel: ObservableObject {
    @Published var email: String = ""
    @Published var pass: String = ""
    @Published var dob: Date = .now
    @Published var anniversary: Date = .now
    @Published var partnerCode: String = ""
    
}


enum SignupState: Hashable {
    case Credentials, Info
}
