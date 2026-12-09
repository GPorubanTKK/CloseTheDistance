import Foundation

func firstOfMonth(date: Date = .now) -> Date {
    return Calendar.current.date(bySetting: .day, value: 1, of: date)!
}
