public import Combine
import Foundation

class CalendarVM: ObservableObject {
    let db = Database.shared
    @Published var month: Date = .now
    @Published var dates: [DateIdea] = []
    @Published var plannedDates: [PlannedDate] = []
    
    
    init() {
        month = firstOfMonth()
        Task {
            let res = await db.retrieveDateIdeas()
            if case .Ok(let data) = res {
                dates = data
            }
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
