import Foundation

enum PlanType: String {
    case Date = "heart.fill"
    case Holiday = "app.gift"
}

enum IdeaType: String, JSON {
    case Food = "pizza.slice"
    case Game = "gamecontroller"
    case Activity = "star.fill"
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
