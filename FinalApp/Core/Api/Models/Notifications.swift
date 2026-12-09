import Foundation

struct NotificationData: JSON {
    var id: UUID = UUID()
    let title: String
    let msg: String
    var timestamp: Date = .now
}
