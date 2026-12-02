import SwiftUI

struct LoginScreen: View {
    @State private var email = ""
    @State private var password = ""
    @Environment(CtdViewmodel.self) var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    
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
                    SecureField("", text: $password, prompt: Text("Password").foregroundStyle(.gray))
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
                            appVm.login(email, password)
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
    @Previewable @State var vm = CtdViewmodel()
    LoginScreen().environment(vm).environment(AppTheme())
}
