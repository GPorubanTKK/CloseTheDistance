import Foundation

class NetworkManager: CTDApi {
    func answerDailyQuestion(answerIndex: Int) async -> Response<Void> {
        return .Error(err: .ServerException)
    }
    
    func joinPartner(self: UUID, partner: UUID) async -> Response<Partner> {
        return .Error(err: .ServerException)
    }
    
    func accountExists(email: String) async -> Response<Bool> {
        return .Error(err: .ServerException)
    }
    
    func validateAccountCode(code: String) async -> Response<UUID> {
        return .Error(err: .ServerException)
    }
    
    func authenticateAccount(email: String, password: String) async -> Response<Account> {
        return .Error(err: .ServerException)
    }
    
    func createAccount(data: AccountCreator) async -> Response<Account> {
        return .Error(err: .ServerException)
    }
    
    func getPartner(self: UUID, partner: UUID) async -> Response<Partner> {
        return .Error(err: .ServerException)
    }
    
    func loadDailyQuestion() async -> Response<QuestionSet> {
        return .Error(err: .ServerException)
    }
    
    func loadDatesFor(month: Date, account: UUID) async -> Response<[PlannedDate]> {
        return .Error(err: .ServerException)
    }
    
    func planDate(idea: DateIdea, date: Date, account: UUID) async -> Response<PlannedDate> {
        return .Error(err: .ServerException)
    }
    
    func unplanDate(date: UUID) async -> Response<Bool> {
        return .Error(err: .ServerException)
    }
    
    func retrieveDateIdeas(self: UUID) async -> Response<[DateIdea]> {
        return .Error(err: .ServerException)
    }
    
    func syncNotifications(user: UUID) async -> Response<[NotificationData]> {
        return .Error(err: .ServerException)
    }
    
}
