import SwiftUI

struct Signup: View {
    @StateObject var vm = SignupViewmodel()
    @ObservedObject var loginVm: LoginViewmodel
    @State var position: [SignupState] = []
    
    var body: some View {
        NavigationStack(path: $position) {
            AccountCredentials(vm: vm, nav: $position)
                .navigationDestination(for: SignupState.self) { dest in
                    switch dest {
                    case .Credentials:
                        AccountCredentials(vm: vm, nav: $position)
                    case .Info:
                        AccountInfo(vm: vm, login: loginVm)
                    }
                }
        }
    }
}
