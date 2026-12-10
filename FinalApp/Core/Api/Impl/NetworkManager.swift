import Foundation

class NetworkManager: CTDApi {
    private let serverAddr = URL(string: "http://10.31.101.140:8080/api")
    
    private init() {}
    
    public static let shared = NetworkManager()
    
    func accountExists(email: String) async -> Response<Bool> {
        return await post(endpoint: "validate/account", body: ["email": email])
    }
    
    func validateAccountCode(code: String) async -> Response<UUID> {
        return await post(endpoint: "validate/code", body: ["code": code])
    }
    
    func authenticateAccount(email: String, password: String) async -> Response<Account> {
        let body: [String: String] = [
            "email": email,
            "password": password
        ]
        return await post(endpoint: "account/auth", body: body)
    }
    
    func createAccount(data: AccountCreator) async -> Response<Account> {
        return await post(endpoint: "account/create", body: data)
    }

    func updateAccount(id: UUID, name: String, email: String) async -> Response<Account> {
        return await post(endpoint: "account/profile", body: ProfileUpdate(id: id, name: name, email: email))
    }

    func changePassword(id: UUID, currentPassword: String, newPassword: String) async -> Response<Void> {
        let response: Response<String> = await post(
            endpoint: "account/password",
            body: PasswordUpdate(id: id, currentPassword: currentPassword, newPassword: newPassword)
        )
        return response.success()
    }
    
    func getPartner(self: UUID, partner: UUID) async -> Response<Partner> {
        let body = [
            "id": self,
            "partner": partner
        ]
        return await post(endpoint: "account/partner", body: body)
    }
    
    func joinPartner(self: UUID, partner: UUID) async -> Response<Partner> {
        return await post(endpoint: "account/partner/join", body: ["id": self, "partner": partner])
    }
    
    func loadDailyQuestion() async -> Response<QuestionSet> {
        return await get(endpoint: "widgets/daily")
    }
    
    func loadDailyResponseQuestion() async -> Response<QuestionSet> {
        return await get(endpoint: "widgets/daily")
    }
    
    func answerDailyQuestion(answerIndex: Int) async -> Response<Void> {
        let res: Response<String> = await post(endpoint: "widgets/daily", body: ["answer": answerIndex])
        return res.success()
    }
    
    func loadDatesFor(month: Date, account: UUID) async -> Response<[PlannedDate]> {
        return await post(endpoint: "calendar", body: ["id": account.uuidString, "after": month.ISO8601Format()])
    }
    
    func planDate(idea: DateIdea, date: Date, account: UUID) async -> Response<PlannedDate> {
        return await put(endpoint: "calendar", body: DateData(idea: idea, date: date, account: account))
    }
    
    nonisolated private struct DateData: JSON {
        let idea: DateIdea
        let date: Date
        let account: UUID
    }

    nonisolated private struct ProfileUpdate: JSON {
        let id: UUID
        let name: String
        let email: String
    }

    nonisolated private struct PasswordUpdate: JSON {
        let id: UUID
        let currentPassword: String
        let newPassword: String
    }
    
    func unplanDate(date: UUID) async -> Response<Void> {
        return await delete(endpoint: "calendar", body: ["id": date]).success()
    }
    
    func retrieveDateIdeas() async -> Response<[DateIdea]> {
        return await get(endpoint: "calendar/ideas")
    }
    
    func syncNotifications(user: UUID) async -> Response<[NotificationData]> {
        return await post(endpoint: "account/notifications", body: ["id": user])
    }
    
    nonisolated private func jsonEncode<T: Codable>(body: T) -> String? {
        do {
            return String(data: try JSONEncoder().encode(body), encoding: .utf8)
        } catch {
            return nil
        }
    }
    
    nonisolated private func jsonDecode<T: Codable>(obj: String) -> T? {
        do {
            if let data = obj.data(using: .utf8) {
                return try JSONDecoder().decode(T.self, from: data)
            }
            return nil
        } catch {
            return nil
        }
    }
    
    @concurrent private func get<T: Codable>(endpoint: String) async -> Response<T> {
        return await request(endpoint: endpoint, method: .GET, body: nil as T?)
    }
    
    @concurrent private func post<B: Codable, R: Codable>(endpoint: String, body: B) async -> Response<R> {
        return await request(endpoint: endpoint, method: .POST, body: body)
    }
    
    @concurrent private func put<B: Codable, R: Codable>(endpoint: String, body: B) async -> Response<R> {
        return await request(endpoint: endpoint, method: .PUT, body: body)
    }
    
    @concurrent private func delete<B: Codable>(endpoint: String, body: B) async -> Response<Void> {
        let res: Response<String> = await request(endpoint: endpoint, method: .DELETE, body: body)
        return res.success()
    }
    
    @concurrent private func request<Body: Codable, Res: Codable>(endpoint: String, method: Method, body: Body?) async -> Response<Res> {
        var request = URLRequest(url: URL(string: endpoint, relativeTo: serverAddr)!)
        request.httpMethod = method.rawValue
        if let bd = body {
            request.httpBody = jsonEncode(body: body)?.data(using: .utf8)
        }
        do {
            let (data, res) = try await URLSession.shared.data(for: request)
            let hRes = res as? HTTPURLResponse
            let status = hRes?.statusCode ?? -1
            if (200 ..< 299).contains(status) {
                let out: Res? = jsonDecode(obj: String(data: data, encoding: .utf8) ?? "")
                if let value = out {
                    return .Ok(data: value)
                }
                return .Error(err: .ServerException)
            } else {
                return .Error(err: .Other(code: status))
            }
        } catch {
            return .Error(err: .BadRequest)
        }
    }
    
    private enum Method: String {
        case GET = "GET"
        case POST = "POST"
        case PUT = "PUT"
        case DELETE = "DELETE"
    }
}
