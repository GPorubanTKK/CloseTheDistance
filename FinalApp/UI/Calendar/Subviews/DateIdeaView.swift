import SwiftUI

struct DateIdeaView: View {
    var idea: DateIdea
    @Environment(AppTheme.self) private var theme: AppTheme

    var body: some View {
        let color: Color =
        switch idea.type {
            case .Food:
                .red
            case .Game:
                .green
            case .Activity:
                .yellow
            }
        let value = switch idea.type {
        case .Food:
            "pizza"
        case .Game:
            "gamecontroller"
        case .Activity:
            "star"
        }

        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(color.opacity(0.4))
                Image(systemName: idea.type.rawValue).foregroundStyle(color.opacity(0.9))
                    .padding()
                    .padding([.leading, .trailing], 10)
                    .font(.title)
            }.fixedSize(horizontal: true, vertical: false)
            VStack {
                Text(idea.title).bold().foregroundStyle(.white)
                Text(idea.desc).foregroundStyle(.white.opacity(0.85))
            }.padding()
            Spacer()
        }.fixedSize(horizontal: false, vertical: true).padding([.trailing]).background {
            RoundedRectangle(cornerRadius: 10).foregroundStyle(theme.cardBackground)
        }.clipShape(RoundedRectangle(cornerRadius: 10))
    }
}


#Preview {
    @Previewable @State var i = DateIdea(title: "Cook A Meal", desc: "cooking", type: .Food)
    DateIdeaView(idea: i).environment(AppTheme())
}
