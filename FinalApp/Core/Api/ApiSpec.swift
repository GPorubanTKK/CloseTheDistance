import Foundation

protocol CTDApi {
    @concurrent func accountExists(email: String) async -> Response<Bool>
    @concurrent func validateAccountCode(code: String) async -> Response<UUID>
    
    @concurrent func authenticateAccount(email: String, password: String) async -> Response<Account>
    @concurrent func createAccount(data: AccountCreator) async -> Response<Account>
    @concurrent func updateAccount(id: UUID, name: String, email: String) async -> Response<Account>
    @concurrent func changePassword(id: UUID, currentPassword: String, newPassword: String) async -> Response<Void>
    @concurrent func getPartner(self: UUID, partner: UUID) async -> Response<Partner>
    @concurrent func joinPartner(self: UUID, partner: UUID) async -> Response<Partner>
    
    @concurrent func loadDailyQuestion() async -> Response<QuestionSet>
    @concurrent func loadDailyResponseQuestion() async -> Response<QuestionSet>
    @concurrent func answerDailyQuestion(answerIndex: Int) async -> Response<Void>
    
    @concurrent func loadDatesFor(month: Date, account: UUID) async -> Response<[PlannedDate]>
    @concurrent func planDate(idea: DateIdea, date: Date, account: UUID) async -> Response<PlannedDate>
    @concurrent func unplanDate(date: UUID) async -> Response<Void>
    @concurrent func retrieveDateIdeas() async -> Response<[DateIdea]>
    
    @concurrent func syncNotifications(user: UUID) async -> Response<[NotificationData]>
}

nonisolated enum Response<T> {
    case Ok(data: T)
    case Error(err: ApiError)
    
    func get() -> T? {
        if case .Ok(let value) = self {
            return value
        } else {
            return nil
        }
    }
    
    func success() -> Response<Void> {
        if case .Error(let err) = self {
            return .Error(err: err)
        }
        return .Ok(data: ())
    }
}

enum ApiError {
    case ServerException
    case BadRequest
    case TimedOut
    case Other(code: Int)
}
