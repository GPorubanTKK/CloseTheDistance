import SwiftUI

struct DashboardView: View {
    @Environment(CtdViewmodel.self) var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    @State private var showingNotifications = false
    
    var body: some View {
        ZStack {
            theme.backgroundGradient
                .ignoresSafeArea()
            
            VStack(spacing: 10) {
                
                
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Couple Name")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                            .foregroundStyle(Color.white)

                        Text("\(appVm.account?.name ?? "??") & \(appVm.partner?.name ?? "??")")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(Color.white)

                    }
                    Spacer()
                    
                    //Here is the button that handles the notifications. It checks
                    //    if there are any unread notifs and if so it creates a red
                    //    circle that disapeares when notifs are opened - AZ
                    Button {
                        appVm.markNotificationsRead()
                        showingNotifications = true
                    } label: {
                        Image(systemName: "bell.fill")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .overlay(alignment: .bottomTrailing) {
                                if appVm.hasUnreadNotifications {
                                    Circle()
                                        .fill(.red)
                                        .frame(width: 11, height: 11)
                                        .overlay {
                                            Circle().stroke(theme.backgroundGradient, lineWidth: 1.5)
                                        }
                                        .offset(x: 3, y: 3)
                                }
                            }
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Notifications")
                    
                }
                .padding(.horizontal)
                
                
                DistanceCardView()
                
            }
            .padding(.top)
        }
        //presents the notification view overtop of the current view
        //    using .sheet to have less transititions, and make the
        //    view feel more unified - AZ
        .sheet(isPresented: $showingNotifications) {
            NavigationStack {
                NotificationView(notifs: appVm.notifications)
                    .navigationTitle("Notifications")
                    
                    .navigationBarTitleDisplayMode(.inline)
                //the next line was added to make sure the navigation title was white rather than black because it wasn't showing up - AZ
                    .toolbarColorScheme(.dark, for: .navigationBar)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Clear") {
                                appVm.clearNotifications()
                            }.foregroundStyle(.white)
                        }
                    }
                    
            }
            .presentationDetents([.medium, .large])
            .presentationBackground(theme.backgroundGradient.opacity(0.8))
           
            
            
        }
        
    }
}

struct AvatarBadge: View {
    let initial: String
    let color: Color
    
    var body: some View {
        ZStack {
            Circle()
                .fill(color)
            Circle()
                .stroke(Color.white.opacity(0.85), lineWidth: 2)
            Text(initial)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.white)
        }
        .frame(width: 34, height: 34)
        .padding(.top)
        
    }
}





#Preview {
    @Previewable @State var vm = CtdViewmodel()
    DashboardView().environment(vm).environment(AppTheme())
}
