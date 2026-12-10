import SwiftUI

@Observable class CtdViewmodel {
    var db: CTDApi = Database.shared
    var account: Account? = nil
    var partner: Partner? = nil
    var notifications: [NotificationData] = []
    var hasUnreadNotifications = false
    var thisOrThat: QuestionSet? = nil
    var signedout: Bool = false
    
    let center = UNUserNotificationCenter.current()
    
    func getThisOrThat() {
        Task {
            let res = await db.loadDailyQuestion()
            if case .Error( _) = res {
                thisOrThat = nil
            } else if case .Ok(let data) = res {
                thisOrThat = data
            }
        }
    }
    
    init() {
        authNotifications()
    }
    
    func syncNotifications() {
        if let acc = account {
            Task {
                if let newNotifications = await db.syncNotifications(user: acc.id).get() {
                    notifications.append(contentsOf: newNotifications)
                    if !newNotifications.isEmpty {
                        hasUnreadNotifications = true
                    }
                    newNotifications.forEach { notif in notify(notif.title, notif.msg) }
                }
            }
        }
    }
    
    private func authNotifications() {
        center.getNotificationSettings { settings in
            if settings.authorizationStatus != .authorized {
                self.center.requestAuthorization(options: [.alert, .badge, .sound]) { success, err in
                    if success {
                        self.syncNotifications()
                    } else if let err {
                        print(err.localizedDescription)
                    }
                }
            }
        }
    }
    
    func login(_ username: String, _ password: String) {
        Task {
            if let res = await db.authenticateAccount(email: username, password: password).get() {
                do {
                    account = res
                    try KeychainManager.shared.save(username.data(using: .utf8)!, name: "username")
                    try KeychainManager.shared.save(password.data(using: .utf8)!, name: "password")
                    syncNotifications()
                    signedout = false
                    if let p = account!.partnerInfo.partner {
                        if let partnerRes = await db.getPartner(self: account!.id, partner: p).get() {
                            partner = partnerRes
                        }
                    }
                } catch {
                    
                }
            } else {
                print("fetch fail")
            }
            
        }
    }
    
    func logout() {
        clearNotifications()
        account = nil
        signedout = true
    }
    
    private func notify(not: NotificationData) {
        notifications.append(not)
        var content = UNMutableNotificationContent()
        content.title = not.title
        content.subtitle = not.msg
        content.sound = .default
        center.add(UNNotificationRequest(
            identifier: UUID().uuidString, content: content, trigger: nil
        ))
    }
    
    func notify(_ title: String, _ message: String = "") {
        notify(not: NotificationData(title: title, msg: message))
        hasUnreadNotifications = true
    }
    
    func markNotificationsRead() {
        hasUnreadNotifications = false
    }
    
    func clearNotifications() {
        notifications = []
        hasUnreadNotifications = false
    }
}

