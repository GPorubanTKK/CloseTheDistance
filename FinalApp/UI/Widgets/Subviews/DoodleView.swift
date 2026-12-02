import SwiftUI

struct DailyDoodle : View {
    @Environment(AppTheme.self) private var theme: AppTheme

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20).foregroundStyle(theme.cardBackground)
            VStack {
                Text("Daily Doodle").font(.largeTitle).bold()
                Text("Coming Soon").font(.title).italic().foregroundStyle(.gray)
            }
        }
    }
}
