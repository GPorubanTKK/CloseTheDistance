import SwiftUI

struct WidgetsView: View {
    @Environment(AppTheme.self) private var theme: AppTheme

    init() {
        InitNavTitle()
    }

    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()

            //changed this to be a horozontal scroll instead of vertical
            //   similar to what we did in class
            //   I will make it more intuitive so the user
            //   knows when to scroll - AZ
            GeometryReader { gp in
                VStack(alignment: .leading, spacing: 16) {
                    Text("Activity Center")
                        .font(.title2.bold())
                        .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHStack(spacing: 16) {
                            ThisOrThat()
                                .containerRelativeFrame(.horizontal)
                                .frame(height: gp.size.height * 0.65)

                            DailyQuestion()
                                .containerRelativeFrame(.horizontal)
                                .frame(height: gp.size.height * 0.65)

                            DailyDoodle()
                                .containerRelativeFrame(.horizontal)
                                .frame(height: gp.size.height * 0.65)
                        }
                        .scrollTargetLayout()
                    }
                    .scrollTargetBehavior(.viewAligned)
                    .contentMargins(.horizontal, 20, for: .scrollContent)

                    Spacer()
                }
                .padding(.top)
            }
        }
        .navigationTitle("Activities")
        .foregroundStyle(.white)
    }
}

#Preview {
    @Previewable @State var vm = CtdViewmodel()
    WidgetsView()
        .environment(vm)
        .environment(AppTheme())
}

