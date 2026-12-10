import Combine
import Foundation

class SignupViewmodel: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var pass: String = ""
    @Published var confirmPass: String = ""
    @Published var dob: Date = Calendar.current.date(byAdding: .year, value: -17, to: .now) ?? .now
    @Published var anniversary: Date = .now
    @Published var partnerCode: String = ""

    var latestEligibleDateOfBirth: Date {
        let today = Calendar.current.startOfDay(for: .now)
        let sixteenthBirthday = Calendar.current.date(byAdding: .year, value: -16, to: today) ?? today
        return Calendar.current.date(byAdding: .day, value: -1, to: sixteenthBirthday) ?? sixteenthBirthday
    }
    
    @concurrent
    func validateCredentials() async -> SignupError {
        let enteredName = await name.trimmingCharacters(in: .whitespacesAndNewlines)
        let enteredEmail = await email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let password = await pass
        let confirmation = await confirmPass
        if enteredName.isEmpty {
            return .MissingName
        }
        if !Self.isValidEmail(enteredEmail) {
            return .InvalidEmail
        }
        if !Self.isValidPassword(password, confirmation: confirmation) {
            return .InvalidPassword
        } else {
            return await checkAccountExists()
        }
    }
    
    @concurrent func createAccount() async -> SignupError {
        let credentialCheck = await validateCredentials()
        guard credentialCheck == .Success else { return credentialCheck }

        let birthday = await dob
        let anniversaryDate = await anniversary
        let today = Calendar.current.startOfDay(for: .now)
        let birthdayStart = Calendar.current.startOfDay(for: birthday)
        let sixteenthBirthday = Calendar.current.date(byAdding: .year, value: 16, to: birthdayStart) ?? .distantFuture
        guard sixteenthBirthday < today,
              Calendar.current.startOfDay(for: anniversaryDate) <= today else {
            return .InvalidDate
        }

        let code = await partnerCode.trimmingCharacters(in: .whitespacesAndNewlines)
        if !code.isEmpty, await Database.shared.validateAccountCode(code: code).get() == nil {
            return .InvalidCode
        }

        let accountData = AccountCreator(
            email: await email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased(),
            name: await name.trimmingCharacters(in: .whitespacesAndNewlines),
            password: await pass,
            anniversary: anniversaryDate,
            birthday: birthday,
            location: LocationInfo(zone: .current, name: ""),
            code: code.isEmpty ? nil : code
        )
        let res = await Database.shared.createAccount(data: accountData).get()
        if let acc = res {
            return .Success
        } else {
            return .ServerError
        }
    }
    
    @concurrent func checkAccountExists() async -> SignupError {
        let normalizedEmail = await email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard Self.isValidEmail(normalizedEmail) else { return .InvalidEmail }
        let res = await Database.shared.accountExists(email: normalizedEmail).get()
        if let exists = res {
            if exists {
                return .AccountExists
            }
            return .Success
        }
        return .ServerError
    }

    static func isValidEmail(_ email: String) -> Bool {
        guard !email.contains(where: { $0.isWhitespace }) else { return false }
        let parts = email.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2, !parts[0].isEmpty else { return false }
        let domainParts = parts[1].split(separator: ".", omittingEmptySubsequences: false)
        return domainParts.count >= 2 && domainParts.allSatisfy { !$0.isEmpty }
    }

    static func isValidPassword(_ password: String, confirmation: String) -> Bool {
        !password.isEmpty && password == confirmation
    }
}


enum SignupState: Hashable {
    case Credentials, Info
}

enum SignupError: String {
    case Success = ""
    case InvalidCode = "Invalid Partner Code"
    case AccountExists = "Account already exists"
    case MissingName = "Enter your name"
    case InvalidEmail = "Enter a valid email address"
    case InvalidPassword = "Passwords must match and cannot be empty"
    case InvalidDate = "You must be older than 16; dates cannot be in the future"
    case ServerError = "Server error, try again later"
}


