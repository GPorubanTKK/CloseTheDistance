import Combine
class LoginViewmodel: ObservableObject {
    @Published var username: String? = nil
    @Published var password: String? = nil
    
    init() { //TODO: Assign from keychain
        do {
            username = String(decoding: try KeychainManager.shared.read(name: "username"), as: UTF8.self)
        } catch {
            username = nil
        }
        
        do {
            password = String(decoding: try KeychainManager.shared.read(name: "password"), as: UTF8.self)
        } catch {
            password = nil
        }
    }
}
