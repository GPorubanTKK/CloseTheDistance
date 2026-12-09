import Foundation

struct Account: JSON {
    let id: UUID
    let name: String
    let email: String
    var partnerInfo: PartnerInfo
    let plan: AccountPlan
    let location: LocationInfo
}

nonisolated struct AccountCreator: JSON {
    let email: String
    let name: String
    let password: String
    let anniversary: Date
    let birthday: Date
    let location: LocationInfo
    let code: String?
}

struct Partner: JSON {
    let name: String
    let location: LocationInfo
    let info: PartnerInfo
}

struct LocationInfo: JSON {
    let zone: TimeZone
    let name: String
}

struct PartnerInfo: JSON {
    var partner: UUID?
    let code: String
    let anniversary: Date
    let birthday: Date
}

enum AccountPlan: JSON {
    case Free, Paid
}


