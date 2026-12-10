import SwiftUI


struct PasswordSecurityView: View {
    @Environment(CtdViewmodel.self) private var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmation = ""
    @State private var message: String?
    @State private var isSaving = false

    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()
            Form {
                Section("Change Password") {
                    SecureField("", text: $currentPassword, prompt: Text("Current password").foregroundStyle(.gray))
                        .textContentType(.password)
                        .textFieldStyle(.plain)
                        .modifier(AccountInputStyle(theme: theme))
                    SecureField("", text: $newPassword, prompt: Text("New password").foregroundStyle(.gray))
                        .textContentType(.newPassword)
                        .textFieldStyle(.plain)
                        .modifier(AccountInputStyle(theme: theme))
                    SecureField("", text: $confirmation, prompt: Text("Confirm new password").foregroundStyle(.gray))
                        .textContentType(.newPassword)
                        .textFieldStyle(.plain)
                        .modifier(AccountInputStyle(theme: theme))
                }
                .listRowBackground(theme.cardBackground)

                if let message {
                    Section {
                        Text(message)
                            .font(.footnote)
                            .foregroundStyle(message == "Password updated" ? .green : .red)
                    }
                    .listRowBackground(theme.cardBackground)
                }

                Section {
                    Button(isSaving ? "Saving..." : "Save Password") {
                        savePassword()
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .background(theme.accentColor, in: RoundedRectangle(cornerRadius: 10))
                    .buttonStyle(.plain)
                    .disabled(isSaving)
                }
                .listRowBackground(theme.cardBackground)
            }
            .scrollContentBackground(.hidden)
            .listRowBackground(theme.cardBackground)
        }
        .foregroundStyle(.white)
        .navigationTitle("Password & Security")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func savePassword() {
        guard !currentPassword.isEmpty else {
            message = "Enter your current password"
            return
        }
        guard SignupViewmodel.isValidPassword(newPassword, confirmation: confirmation) else {
            message = SignupError.InvalidPassword.rawValue
            return
        }
        guard let account = appVm.account else {
            message = "Sign in again before changing your password"
            return
        }

        isSaving = true
        Task {
            let result = await appVm.db.changePassword(
                id: account.id,
                currentPassword: currentPassword,
                newPassword: newPassword
            )
            if case .Ok = result {
                message = "Password updated"
                currentPassword = ""
                newPassword = ""
                confirmation = ""
            } else {
                message = "Current password is incorrect or the password could not be updated."
            }
            isSaving = false
        }
    }
}
