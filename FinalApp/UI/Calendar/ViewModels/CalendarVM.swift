public import Combine
import Foundation

class CalendarVM: ObservableObject {
    let db = Database.shared
    @Published var month: Date = .now
    @Published var dates: [DateIdea] = [
        DateIdea(title: "Cook a meal", desc: "Cook lunch together", type: .Food)
    ]
    @Published var plannedDates: [PlannedDate] = []
    @Published var dateIdeas: [DateIdea] = []
    
    
    init() {
        month = firstOfMonth()
        Task {
            dates = await db.retrieveDateIdeas().get() ?? []
        }
    }
    
    func planDate(_ date: Date, _ idea: DateIdea, _ user: Account) {
        Task {
            if let planned = await db.planDate(idea: idea, date: date, account: user.id).get() {
                plannedDates.append(planned)
            }
        }
    }
    
    func nextMonth() {
        month = Calendar.current.date(byAdding: .month, value: 1, to: month)!
    }
    
    func prevMonth() {
        month = Calendar.current.date(byAdding: .month, value: -1, to: month)!
    }
}
