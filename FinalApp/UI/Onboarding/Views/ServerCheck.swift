import SwiftUI

struct ServerCheck: View {
    @Environment(CtdViewmodel.self) var vm
    @ObservedObject var loginVm: LoginViewmodel
    
    var body: some View {
        ZStack {
            
        }.task {
            vm.login(loginVm.username ?? "", loginVm.password ?? "")
        }
    }
}
