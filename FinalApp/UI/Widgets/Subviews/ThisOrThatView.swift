import SwiftUI
struct ThisOrThat : View {
    @StateObject var vm: ThisOrThatVM = ThisOrThatVM()
    @Environment(CtdViewmodel.self) var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    
    var body: some View {
        
        ZStack {
            RoundedRectangle(cornerRadius: 20).foregroundStyle(theme.cardBackground)
            VStack {
                Text("This Or That").bold().font(.system(.largeTitle))
                Text("\(vm.answer.question)?")
                HStack {
                    Button {
                        vm.pickLeft()
                    } label: {
                        ThisOrThatButton(text: vm.answer.answers[0], selected: vm.choice < 1)
                    }.disabled(vm.choice != -1)
                    Button {
                        vm.pickRight()
                    } label: {
                        ThisOrThatButton(text: vm.answer.answers[1], selected: vm.choice != 0)
                    }.disabled(vm.choice != -1)
                }
            }.padding()
        }.foregroundStyle(.white)
    }
}

struct ThisOrThatButton: View {
    var text: String
    var selected: Bool
    @Environment(AppTheme.self) private var theme: AppTheme
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20).foregroundStyle(selected ? theme.accentColor : .gray.opacity(0.3))
            Text(text).foregroundStyle(.white).padding([.leading, .trailing]).bold()
        }.padding()
    }
}

#Preview {
    @Previewable @State var vm = CtdViewmodel()
    ThisOrThat().environment(vm).environment(AppTheme())
}
