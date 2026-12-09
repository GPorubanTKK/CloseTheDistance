
import SwiftUI

// 1. Create a model to hold both the title and date


struct NotificationView: View {
    @Environment(AppTheme.self) private var theme: AppTheme
    
    // Sample data using the new model
    let notifs: [NotificationData]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                if(notifs.isEmpty) {
                    Text("None for now").foregroundStyle(.white).italic()
                } else {
                    ForEach(notifs, id: \.id) { item in
                        // Individual Notification Card
                        HStack(spacing: 16) {
                            // Accent indicator bar
                            RoundedRectangle(cornerRadius: 4)
                                .fill(theme.accentColor)
                                .frame(width: 4, height: 40)
                            
                            // Title and Date
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.title)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text(item.timestamp, format: .dateTime.month().day().year())
                                    .font(.subheadline)
                                    .foregroundColor(theme.secondaryAccentColor)
                            }
                            
                            Spacer()
                            
                            // Optional calendar icon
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
