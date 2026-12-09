import Foundation

class NetworkManager: CTDApi {
    private let serverAddr = URL(string: "")
    
    private init() {}
    
    public static let shared = NetworkManager()
    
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
    
    private func jsonEncode<T: Codable>(body: T) -> String? {
        do {
            return String(data: try JSONEncoder().encode(body), encoding: .utf8)
        } catch {
            return nil
        }
    }
    private func jsonDecode<T: Codable>(obj: String) -> T? {
        do {
            if let data = obj.data(using: .utf8) {
                return try JSONDecoder().decode(T.self, from: data)
            }
            return nil
        } catch {
            return nil
        }
    }
    
//    @concurrent private func get<T>(endpoint: String) async -> Response<T> {
//        let request = URLRequest(url: URL(string: endpoint, relativeTo: serverAddr)!)
//        
//    }
//    
//    @concurrent private func post<B, R>(endpoint: String, body: B) async -> Response<R> {
//        
//    }
//    
//    @concurrent private func delete<B>(endpoint: String, maybe: B) async -> Response<Void> {
//        
//    }
}
