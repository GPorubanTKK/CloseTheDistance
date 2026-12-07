import SwiftUI
import UIKit

struct AccountView: View {
    @State private var notificationsEnabled = true
    @State private var darkModeEnabled = false
    @Environment(CtdViewmodel.self) var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    
    init() {
        InitNavTitle()
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                theme.backgroundGradient
                    .ignoresSafeArea()
                
                List {
                    Section {
                        HStack(spacing: 16) {
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundStyle(theme.accentColor)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(appVm.account?.name ?? "Name")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .foregroundStyle(Color.white)
                                Text(appVm.account?.email ?? "e@mail.com")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.white)
                            }
                        }
                        .padding(.vertical, 6)
                    }.listRowBackground(theme.cardBackground)

                    Section("Partner Code") {
                        CodeDisplay()
                    }
                    .listRowBackground(theme.cardBackground)
                    
                    // Account sections
                    Section("Account") {
                        NavigationLink(destination: Text("Edit Profile Screen")) {
                            Label {
                                Text("Edit Profile")
                                    .foregroundStyle(.white)
                            } icon: {
                                Image(systemName: "pencil")
                                    .foregroundStyle(theme.accentColor)
                            }
                        }

                        NavigationLink(destination: Text("Security & Password Screen")) {
                            Label {
                                Text("Password & Security")
                                    .foregroundStyle(.white)
                            } icon: {
                                Image(systemName: "lock")
                                    .foregroundStyle(theme.accentColor)
                            }
                        }

                        NavigationLink(destination: Text("Billing Details Screen")) {
                            Label {
                                Text("Subscription")
                                    .foregroundStyle(.white)
                            } icon: {
                                Image(systemName: "creditcard")
                                    .foregroundStyle(theme.accentColor)
                            }
                        }

                        NavigationLink(destination: Text("Location Settings Screen")) {
                            Label {
                                Text("Location")
                                    .foregroundStyle(.white)
                            } icon: {
                                Image(systemName: "map")
                                    .foregroundStyle(theme.accentColor)
                            }
                        }
                    }.listRowBackground(theme.cardBackground)
                    
                    // Preferences Section
                    Section("Preferences") {
                        Toggle(isOn: $notificationsEnabled) {
                            Label {
                                Text("Allow Notifications")
                                    .foregroundStyle(Color.white)
                            } icon: {
                                Image(systemName: "bell")
                                    .foregroundStyle(theme.accentColor)
                            }
                        }
                        .tint(theme.accentColor)
                        
                        NavigationLink(destination: ThemeSettingsView()) {
                            Label {
                                Text("Color Scheme")
                                    .foregroundStyle(Color.white)
                            } icon: {
                                Image(systemName: "circle.lefthalf.filled")
                                    .foregroundStyle(theme.accentColor)
                            }
                        }
                    }.listRowBackground(theme.cardBackground)
                    
                    //Sign out button
                    Section {
                        Button(role: .destructive) {
                            appVm.logout()
                        } label: {
                            HStack {
                                Spacer()
                                Text("Sign Out")
                                    .fontWeight(.medium)
                                Spacer()
                            }
                        }
                    }.listRowBackground(theme.cardBackground)
                }.listRowBackground(theme.cardBackground)
       
                .scrollContentBackground(.hidden)
            }.listRowBackground(theme.cardBackground)
            .navigationTitle("Account")
            .foregroundStyle(Color.white)
        }
    }
}

#Preview {
    @Previewable @State var vm = CtdViewmodel()
    AccountView().environment(vm).environment(AppTheme())
}
