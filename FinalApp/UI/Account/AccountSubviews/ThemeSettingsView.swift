import SwiftUI


//this sets the theme which is exported through every other view
//    it does this by creating and environment variable
//    just copy "@Environment(AppTheme.self) private var theme: AppTheme"
//
struct ThemeSettingsView: View {
    @Environment(AppTheme.self) private var theme: AppTheme

    var body: some View {
        ZStack {
            theme.backgroundGradient
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    preview

                    VStack(spacing: 18) {
                        colorSlider("Red", value: theme.red, color: .red) { theme.red = $0 }
                        colorSlider("Green", value: theme.green, color: .green) { theme.green = $0 }
                        colorSlider("Blue", value: theme.blue, color: .blue) { theme.blue = $0 }

                        Button("Reset to Default") {
                            theme.reset()
                        }
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
                }
                .padding()
            }
        }
        .navigationTitle("Color Scheme")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(.white)
    }

    private var preview: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Live Preview")
                .font(.headline)

            HStack(spacing: 12) {
                Circle()
                    .fill(theme.accentColor)
                    .frame(width: 42, height: 42)
                    .overlay {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.white)
                    }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Your Color Scheme")
                        .font(.headline)
                    Text("Accent and background preview")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.75))
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(theme.cardBackground, in: RoundedRectangle(cornerRadius: 16))

            //This is what displays and creates the color bar preview
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    LinearGradient(
                        colors: [theme.accentColor, theme.secondaryAccentColor],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 12)
        }
        .padding()
        .background(.black.opacity(0.18), in: RoundedRectangle(cornerRadius: 18))
    }

    private func colorSlider(
        _ channel: String,
        value: Double,
        color: Color,
        onChange: @escaping (Double) -> Void
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(channel)
                Spacer()
                Text("\(Int(value * 255))")
                    .foregroundStyle(.white.opacity(0.75))
                    .monospacedDigit()
            }

            Slider(value: Binding(get: { value }, set: onChange), in: 0...1)
                .tint(color)
                .accessibilityLabel("\(channel) color")
                .accessibilityValue("\(Int(value * 255))")
        }
    }
}

#Preview {
    NavigationStack {
        ThemeSettingsView()
            .environment(AppTheme())
    }
}
