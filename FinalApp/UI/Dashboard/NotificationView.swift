
import SwiftUI



struct NotificationView: View {
    @Environment(AppTheme.self) private var theme: AppTheme
    
    let notifs: [NotificationData]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                if(notifs.isEmpty) {
                    Text("None for now").foregroundStyle(.white).italic()
                } else {
                    ForEach(notifs, id: \.id) { item in
                        //style for each notification card
                        HStack(spacing: 16) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(theme.accentColor)
                                .frame(width: 4, height: 40)
                            
                            //does the title of the notif
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.title)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                //does the daye of the notif
                                Text(item.timestamp, format: .dateTime.month().day().year())
                                    .font(.subheadline)
                                    .foregroundColor(theme.secondaryAccentColor)
                            }
                            
                            Spacer()
                            
                            //an icon for style
                            Image(systemName: "bell.fill")
                                .foregroundColor(theme.accentColor.opacity(0.8))
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(theme.cardBackground)
                        )
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    NotificationView(notifs: [
        NotificationData(title: "Go to the park", msg: ""),
        NotificationData(title: "Birdwatch together", msg: ""),
        NotificationData(title: "Coffee date downtown", msg: "")
    ]).environment(AppTheme())
}
