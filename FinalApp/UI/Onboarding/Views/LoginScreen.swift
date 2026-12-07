import SwiftUI

struct LoginScreen: View {
    @Environment(AppTheme.self) private var theme: AppTheme
    @ObservedObject var vm: LoginViewmodel
    @State var email = ""
    @State var pass = ""
    
    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()
            VStack(spacing: 18) {
                Spacer()
                    // Header
                    VStack(spacing: 6) {
                        Text("Welcome Back")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                        Text("Sign in to continue")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }.padding(.bottom, 16)
                    //Email field
                TextField("", text: $email, prompt: Text("Email address").foregroundStyle(.gray))
                        .padding(14)
                        .background(theme.cardBackground)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    //Password textfield
                SecureField("", text: $pass, prompt: Text("Password").foregroundStyle(.gray))
                        .padding(14)
                        .background(theme.cardBackground)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                    //Sign in button
                    Button {
                        // Trigger login state change
                        withAnimation {
                            vm.username = email
                            vm.password = pass
                        }
                    } label: {
                        Text("Sign In")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(14)
                            .background(theme.accentColor)
                            .cornerRadius(10)
                        }.padding(.top, 8)
                        Spacer()
                    }.padding(.horizontal, 24)
                }.preferredColorScheme(.dark)
            }
        }

#Preview {
    @Previewable @StateObject var vm = LoginViewmodel()
    LoginScreen(vm: vm).environment(AppTheme())
}
