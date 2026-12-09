import Combine
import Foundation

class SignupViewmodel: ObservableObject {
    @Published var email: String = ""
    @Published var pass: String = ""
    @Published var confirmPass: String = ""
    @Published var dob: Date = .now
    @Published var anniversary: Date = .now
    @Published var partnerCode: String = ""
    
    @concurrent
    func validateCredentials() async -> SignupError {
        let intPass = await pass
        let intConfPass = await confirmPass
        if intPass.isEmpty || intPass != intConfPass {
            return .InvalidPassword
        } else {
            return await checkAccountExists()
        }
    }
    
    @concurrent func createAccount() async -> SignupError {
        let res = await Database.shared.createAccount(data: AccountCreator(email: email, name: "", password: pass, anniversary: anniversary, birthday: dob, location: LocationInfo(zone: .current, name: ""), code: partnerCode.isEmpty ? nil : partnerCode)).get()
        if let acc = res {
            return .Success
        } else {
            return .ServerError
        }
    }
    
    @concurrent func checkAccountExists() async -> SignupError {
        let res = await Database.shared.accountExists(email: email).get()
        if let exists = res {
            if exists {
                return .AccountExists
            }
            return .Success
        }
        return .ServerError
    }
}


enum SignupState: Hashable {
    case Credentials, Info
}

enum SignupError: String {
    case Success = ""
    case Child = "Must be over 16 to sign up"
    case InvalidCode = "Invalid Partner Code"
    case AccountExists = "Account already exists"
    case InvalidPassword = "Passwords do not match"
    case ServerError = "Server error, try again later"
}


