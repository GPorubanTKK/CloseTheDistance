import SwiftUI

struct AccountInputStyle: ViewModifier {
    let theme: AppTheme

    func body(content: Content) -> some View {
        content
            .padding(14)
            .background(theme.cardBackground)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
            }
    }
}

struct EditProfileView: View {
    @Environment(CtdViewmodel.self) private var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    @State private var name = ""
    @State private var email = ""
    @State private var message: String?
    @State private var isSaving = false

    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()

            Form {
                Section {
                    TextField("", text: $name, prompt: Text("Name").foregroundStyle(.gray))
                        .textContentType(.name)
                        .textInputAutocapitalization(.words)
                        .textFieldStyle(.plain)
                        .modifier(AccountInputStyle(theme: theme))

                    TextField("", text: $email, prompt: Text("Email").foregroundStyle(.gray))
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.plain)
                        .modifier(AccountInputStyle(theme: theme))
                } header: {
                    Text("Profile")
                        .foregroundStyle(.white.opacity(0.8))
                }
                .listRowBackground(theme.cardBackground)

                if let message {
                    Section {
                        Text(message)
                            .font(.footnote)
                            .foregroundStyle(message == "Profile updated" ? .green : .red)
                    }
                    .listRowBackground(theme.cardBackground)
                }

                Section {
                    Button(isSaving ? "Saving..." : "Save Changes") {
                        saveProfile()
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
        
        
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            name = appVm.account?.name ?? ""
            email = appVm.account?.email ?? ""
        }
    }

    private func saveProfile() {
        let updatedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let updatedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !updatedName.isEmpty else {
            message = "Enter your name"
            return
        }
        guard SignupViewmodel.isValidEmail(updatedEmail) else {
            message = "Enter a valid email address"
            return
        }
        guard let account = appVm.account else {
            message = "Sign in again before changing your profile"
            return
        }

        isSaving = true
        Task {
            let result = await appVm.db.updateAccount(id: account.id, name: updatedName, email: updatedEmail)
            if let updatedAccount = result.get() {
                appVm.account = updatedAccount
                message = "Profile updated"
            } else {
                message = "Email may already be in use. Check your details and try again."
            }
            isSaving = false
        }
    } 

}
