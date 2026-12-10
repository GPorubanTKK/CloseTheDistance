import SwiftUI

struct DailyQuestion : View {
    @StateObject private var vm = DailyQuestionVM()
    @Environment(AppTheme.self) private var theme: AppTheme

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20).foregroundStyle(theme.cardBackground)
            VStack(spacing: 18) {
                Text("Daily Question").font(.largeTitle).bold()

                Text(vm.question?.question ?? "Loading question...")
                    .font(.title3)
                    .multilineTextAlignment(.center)

                TextField("Your answer", text: $vm.response, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .foregroundStyle(theme.cardBackground)
                    .lineLimit(2...4)
                    .disabled(vm.submitted)

                Button(vm.submitted ? "Submitted" : "Submit") {
                    vm.submit()
                }
                .buttonStyle(.borderedProminent)
                .disabled(vm.submitted || vm.response.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding()
        }
        .foregroundStyle(.white)
    }
}
