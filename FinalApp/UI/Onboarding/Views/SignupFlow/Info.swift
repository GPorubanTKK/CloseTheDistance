import SwiftUI

struct AccountInfo: View {
    @Environment(AppTheme.self) var theme: AppTheme
    @ObservedObject var vm: SignupViewmodel
    @ObservedObject var login: LoginViewmodel
    @State private var validationMessage: String?
    
    var body: some View {
        //get dob, partner code, anniversary date
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()
            VStack(spacing: 18) {
                Spacer()
                VStack(spacing: 6) {
                    Text("Almost done")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)
                    Text("Enter your info to continue")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }.padding(.bottom, 16)
                DatePicker("Date of Birth", selection: $vm.dob, in: ...vm.latestEligibleDateOfBirth, displayedComponents: [.date])
                .padding(14)
                .background(theme.cardBackground)
                .foregroundStyle(.white)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
                DatePicker("Anniversary", selection: $vm.anniversary, in: ...Calendar.current.startOfDay(for: .now), displayedComponents: [.date])
                .padding(14)
                .background(theme.cardBackground)
                .foregroundStyle(.white)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
                TextField("", text: $vm.partnerCode, prompt: Text("Partner Code").foregroundStyle(.gray))
                        .padding(14)
                        .background(theme.cardBackground)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                        .keyboardType(.namePhonePad)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                if let validationMessage {
                    Text(validationMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                Button {
                    Task {
                        let err = await vm.createAccount()
                        if(err == .Success) {
                            validationMessage = nil
                            login.username = vm.email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                            login.password = vm.pass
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
