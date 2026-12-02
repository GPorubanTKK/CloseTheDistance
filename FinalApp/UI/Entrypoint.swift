import SwiftUI

struct Entrypoint: View {
    @State var vm = CtdViewmodel()
    @State private var theme = AppTheme()
    
    var body: some View {
        if(vm.account != nil) {
            MainContent().environment(vm).environment(theme).tint(theme.accentColor)
        } else {
            LoginScreen().environment(vm).environment(theme).tint(theme.accentColor)
        }
    }
}

#Preview {
    Entrypoint()
}
