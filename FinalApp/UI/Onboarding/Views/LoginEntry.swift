import SwiftUI
struct LoginEntry: View {
    @StateObject var vm = LoginViewmodel()
    
    var body: some View {
        let signedIn = vm.password != nil && !vm.username.isEmpty
        if signedIn {
            ServerCheck(loginVm: vm)
        } else if !vm.username.isEmpty {
            LoginScreen(vm: vm)
        } else {
            Signup(loginVm: vm)
        }
    }
}
