import Foundation

class Database: CTDApi {
    typealias AccRecord = (password: String, acc: Account)
    typealias NotificationRecord = (
        from: UUID?,
        to: UUID?,
        notif: NotificationData
    )
    typealias DateRecord = (planner: UUID, date: PlannedDate)
    
    var accounts: [AccRecord]
    var notifications: [NotificationRecord]
    var thisOrThat: QuestionSet? = nil
    var dates: [DateRecord]
    var dateIdeas: [DateIdea]
    
    public static let shared = Database()
    
    private init() {
        let janeID = UUID()
        let bingleyID = UUID()
        let jane = Account(
            id: janeID,
            name: "Jane Bennet",
            email: "janebennet@aol.com",
            partnerInfo: PartnerInfo(
                partner: bingleyID,
                code: "ABCDEF", anniversary: .now, birthday: .now
            ),
            plan: .Free,
            location: LocationInfo(
                zone: TimeZone(identifier: "Europe/London")!, name: "Longburough"
            )
        )
        let bingley = Account(
            id: bingleyID,
            name: "Mr. Bingley",
            email: "bingley@gmail.com",
            partnerInfo: PartnerInfo(partner: janeID, code: "LMNOPQ", anniversary: .now, birthday: .now),
            plan: .Free,
            location: LocationInfo(zone: TimeZone(identifier: "Europe/London")!, name: "Netherfield")
        )
        accounts = [
            ("PNP1", jane),
            ("PNP2", bingley)
        ]
        notifications = []
        dates = []
        dateIdeas = [
            DateIdea(title: "Watch a movie", desc: "hop on watch2gether", type: .Activity),
            DateIdea(title: "Board game tournament", desc: "best 2 outta 3", type: .Game),
            DateIdea(title: "Cooking comp", desc: "Race eachother to prepare a dish", type: .Food),
            DateIdea(title: "Food review", desc: "Pretend to be a food critic", type: .Food),
            DateIdea(title: "Sightseeing", desc: "Go out and show off a special feature of your town", type: .Activity)
        ]
    }
    
    func accountExists(email: String) async -> Response<Bool> {
        let normalizedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let exists = accounts.contains { (password: String, acc: Account) in
            return acc.email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == normalizedEmail
        }
        return .Ok(data: exists)
    }
    
    func validateAccountCode(code: String) async -> Response<UUID> {
        let acc = accounts.first { (password: String, acc: Account) in
            return acc.partnerInfo.code == code
        }
        if acc == nil {
            return .Error(err: .BadRequest)
        } else {
            return .Ok(data: acc!.acc.id)
        }
    }
    
    func authenticateAccount(email: String, password: String) async -> Response<Account> {
        let accs = accounts
            .filter { record in record.password == password && record.acc.email == email }
            .map { record in record.acc }
        if accs.count != 1 {
            return .Error(err: .BadRequest)
        } else {
            return .Ok(data: accs[0])
        }
    }
    
    func createAccount(data: AccountCreator) async -> Response<Account> {
        let exists = await accountExists(email: data.email)
        if case .Error(let err) = exists {
            return .Error(err: err)
        } else if case .Ok(let exists) = exists {
            if exists {
                return .Error(err: .BadRequest)
            } else {
                var partner: UUID? = nil
                if data.code != nil {
                    let validate = await validateAccountCode(code: data.code!)
                    if case .Error(let err) = validate {
                        return .Error(err: err)
                    } else if case .Ok(let id) = validate {
                        partner = id
                    }
                } else {
                    partner = nil
                }
                let code = String((0 ..< 6).map({ _ in randomChar() }))
                let acc = Account(id: UUID(), name: data.name, email: data.email, partnerInfo: PartnerInfo(partner: partner, code: code, anniversary: data.anniversary, birthday: data.birthday), plan: .Paid, location: data.location)
                accounts.append((data.password, acc))
                return .Ok(data: acc)
            }
        }
        return .Error(err: .ServerException)
    }

    func updateAccount(id: UUID, name: String, email: String) async -> Response<Account> {
        guard let accountIndex = accounts.firstIndex(where: { $0.acc.id == id }) else {
            return .Error(err: .BadRequest)
        }

        let updatedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let updatedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !updatedName.isEmpty, !updatedEmail.isEmpty else {
            return .Error(err: .BadRequest)
        }

        let emailAlreadyUsed = accounts.indices.contains { index in
            index != accountIndex && accounts[index].acc.email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == updatedEmail
        }
        guard !emailAlreadyUsed else { return .Error(err: .BadRequest) }

        let existing = accounts[accountIndex]
        let updatedAccount = Account(
            id: existing.acc.id,
            name: updatedName,
            email: updatedEmail,
            partnerInfo: existing.acc.partnerInfo,
            plan: existing.acc.plan,
            location: existing.acc.location
        )
        accounts[accountIndex] = (existing.password, updatedAccount)
        return .Ok(data: updatedAccount)
    }

    func changePassword(id: UUID, currentPassword: String, newPassword: String) async -> Response<Void> {
        guard let accountIndex = accounts.firstIndex(where: { $0.acc.id == id }),
              accounts[accountIndex].password == currentPassword,
              !newPassword.isEmpty else {
            return .Error(err: .BadRequest)
        }
        accounts[accountIndex] = (newPassword, accounts[accountIndex].acc)
        return .Ok(data: ())
    }
    
    private func randomChar() -> Character {
        (65 ... 90).randomElement().map(UnicodeScalar.init)!.map(Character.init)!
    }
    
    func getPartner(self: UUID, partner: UUID) async -> Response<Partner> {
        if let partnerId = findUserById(self)?.partnerInfo.partner {
            if partnerId == partner, let p = findUserById(partner) {
                return .Ok(data: Partner(name: p.name, location: p.location, info: p.partnerInfo))
            } else {
                return .Error(err: .BadRequest)
            }
        } else {
            return .Error(err: .BadRequest)
        }
    }
    
    func loadDailyQuestion() async -> Response<QuestionSet> {
        if thisOrThat == nil {
            thisOrThat = tOrTs.randomElement()!
        }
        return .Ok(data: thisOrThat!)
    }

    func loadDailyResponseQuestion() async -> Response<QuestionSet> {
        await loadDailyQuestion()
    }
    
    func loadDatesFor(month: Date, account: UUID) async -> Response<[PlannedDate]> {
        return .Ok(data: dates.filter { record in
            record.planner == account
        }.map { record in record.date })
    }
    
    func answerDailyQuestion(answerIndex: Int) async -> Response<Void> {
        return .Error(err: .ServerException)
    }
    
    func unplanDate(date: UUID) async -> Response<Void> {
        dates.removeAll { d in d.date.id == date }
        return .Ok(data: ())
    }
    
    func planDate(idea: DateIdea, date: Date, account: UUID) async -> Response<PlannedDate> {
        let d = PlannedDate(id: UUID(), info: idea, day: date)
        dates.append((planner: account, date: d))
        return .Ok(data: d)
    }
    
    func retrieveDateIdeas() async -> Response<[DateIdea]> {
        return .Ok(data: dateIdeas)
    }
    
    func joinPartner(self: UUID, partner: UUID) async -> Response<Partner> {
        return .Error(err: .ServerException)
    }
    
    func syncNotifications(user: UUID) async -> Response<[NotificationData]> {
        let pending = notifications
            .filter { record in record.to == user }
        notifications.removeAll { record in pending.contains(where: { r in r == record }) }
        return .Ok(data: pending.map { record in record.notif })
    }
    
    private func findUserById(_ id: UUID) -> Account? {
        return accounts
            .filter { record in record.acc.id == id }
            .map { record in record.acc }
            .first
    }
    
    func doLogin(_ username: String, _ password: String) -> Account? {
        let accs = accounts
            .filter { record in record.password == password && record.acc.email == username }
            .map { record in record.acc }
        if accs.count != 1 {
            return nil
        } else {
            return accs[0]
        }
    }
    
    private func uploadNotification(_ notif: NotificationData, _ uploader: UUID, _ forUser: UUID?) {
        notifications.append((
            from: uploader,
            to: forUser,
            notif: notif
        ))
    }
}

private let tOrTs: [QuestionSet] = [
    QuestionSet(question: "Cats or Dogs", answers: ["Cats", "Dogs"]),
    QuestionSet(question: "Tacos or Pizza", answers: ["Tacos", "Pizza"]),
    QuestionSet(question: "Mountains or Beach", answers: ["Mountains", "Beach"])
]

