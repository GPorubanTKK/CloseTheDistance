import Playgrounds
import SwiftUI

struct MainContent: View {
    @State var selection = 0
    @Environment(AppTheme.self) private var theme: AppTheme
    
    var body: some View {
        TabView(selection: $selection) {
            DashboardView().tabItem {
                Label("Dashboard", systemImage: "square.grid.2x2")
            }.tag(0)
            CalenderView().tabItem {
                Label("Dates", systemImage: "calendar")
            }.tag(1)
            WidgetsView().tabItem {
                Label("Games", systemImage: "widget.small")
            }.tag(2)
            AccountView().tabItem {
                Label("Account", systemImage: "person.crop.circle")
            }.tag(3)
        }
        .tint(theme.accentColor)
    }
}

#Preview {
    @Previewable @State var vm = CtdViewmodel()
    MainContent().environment(vm).environment(AppTheme())
}
