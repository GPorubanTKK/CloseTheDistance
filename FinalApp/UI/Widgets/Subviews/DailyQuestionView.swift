import SwiftUI

struct DailyQuestion : View {
    @Environment(AppTheme.self) private var theme: AppTheme
    
    
    //TODO complete this and fill it out

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20).foregroundStyle(theme.cardBackground)
            VStack {
                Text("Daily Question").font(.largeTitle).bold()
                Text("Coming Soon").font(.title).italic().foregroundStyle(.gray)
            }
        }
    }
}
