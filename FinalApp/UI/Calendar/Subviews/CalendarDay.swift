import SwiftUI
struct CalendarDay : View {
    var day: Int
    var dayType: PlanType?
    
    
    var body: some View {
        ZStack {
            Circle().foregroundStyle(.gray.opacity(0.2)).shadow(color: .black, radius: 1)
            VStack {
                Text(day, format: .number).minimumScaleFactor(0.6)
                Image(systemName: dayType?.rawValue ?? "").font(.system(size: 10))
            }
        }
    }
}

#Preview {
    CalendarDay(day: 30, dayType: .Holiday)
}
