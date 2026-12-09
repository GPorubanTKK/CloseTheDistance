import SwiftUI
struct LoginEntry: View {
    @StateObject var vm = LoginViewmodel()
    
    var body: some View {
        let signedIn = vm.password != nil && vm.username != nil
        if signedIn {
            ServerCheck(loginVm: vm)
        } else if vm.username != nil {
            LoginScreen(vm: vm)
        } else {
            Signup(loginVm: vm)
        }
    }
}
