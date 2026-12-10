import Foundation

enum PlanType: String {
    case Date = "heart.fill"
    case Holiday = "app.gift"
}

enum IdeaType: String, JSON {
    case Food
    case Game
    case Activity
}

struct PlannedDate: JSON {
    let id: UUID
    let info: DateIdea
    let day: Date
}

struct DateIdea: JSON {
    let title: String
    let desc: String
    let type: IdeaType
}
