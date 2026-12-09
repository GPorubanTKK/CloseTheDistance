import Foundation

func firstOfMonth(date: Date = .now) -> Date {
    return Calendar.current.dateInterval(of: .month, for: date)!.start
}
