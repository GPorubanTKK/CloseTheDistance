import SwiftUI

@Observable class CtdViewmodel {
    var db: CTDApi = Database.shared
    var account: Account? = nil
    var partner: Partner? = nil
    var notifications: [NotificationData] = []
    var hasUnreadNotifications = false
    var generatedIdeas: [DateIdea] = []
    var thisOrThat: QuestionSet? = nil
    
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
    
    func syncNotifications() {
        if let acc = account {
            Task {
                if let newNotifications = await db.syncNotifications(user: acc.id).get() {
                    notifications.append(contentsOf: newNotifications)
                    if !newNotifications.isEmpty {
                        hasUnreadNotifications = true
                    }
                    newNotifications.forEach {notif in notify(notif.title, notif.msg) }
                }
            }
        }
    }
    
    func login(_ username: String, _ password: String) {
        Task {
            if let res = await db.authenticateAccount(email: username, password: password).get() {
                account = res
                syncNotifications()
                if let p = account!.partnerInfo.partner {
                    if let partnerRes = await db.getPartner(self: account!.id, partner: p).get() {
                        partner = partnerRes
                    }
                }
            }

        }
    }
    
    func logout() {
        clearNotifications()
        account = nil
    }
    
    private func notify(not: NotificationData) {
        notifications.append(not)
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

