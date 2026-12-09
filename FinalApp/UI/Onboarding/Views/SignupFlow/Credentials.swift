import SwiftUI

struct AccountCredentials: View {
    @ObservedObject var vm: SignupViewmodel
    @Environment(AppTheme.self) var theme: AppTheme
    @Binding var nav: [SignupState]
    @State private var validationMessage: String?
    
    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()
            VStack(spacing: 18) {
                Spacer()
                    // Header
                    VStack(spacing: 6) {
                        Text("Welcome")
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                        Text("Create an account to continue")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }.padding(.bottom, 16)
                TextField("", text: $vm.name, prompt: Text("Name").foregroundStyle(.gray))
                    .padding(14)
                    .background(theme.cardBackground)
                    .foregroundStyle(.white)
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4), lineWidth: 1))
                    .textContentType(.name)
                    .textInputAutocapitalization(.words)
                    //Email field
                TextField("", text: $vm.email, prompt: Text("Email address").foregroundStyle(.gray))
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
                SecureField("", text: $vm.pass, prompt: Text("Password").foregroundStyle(.gray))
                        .padding(14)
                        .background(theme.cardBackground)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                SecureField("", text: $vm.confirmPass, prompt: Text("Confirm Password").foregroundStyle(.gray))
                        .padding(14)
                        .background(theme.cardBackground)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                
                    if let validationMessage {
                        Text(validationMessage)
                            .font(.footnote)
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    //Sign in button
                    Button {
                        Task {
                            let err = await vm.validateCredentials()
                            if(err == .Success) {
                                validationMessage = nil
                                nav = [.Info]
                            } else {
                                validationMessage = err.rawValue
                            }
                        }
                    } label: {
                        Text("Continue")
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
