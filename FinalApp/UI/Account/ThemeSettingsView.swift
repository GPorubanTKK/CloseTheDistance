import SwiftUI


//this sets the theme which is exported through every other view
//    it does this by creating and environment variable
//    just copy "@Environment(AppTheme.self) private var theme: AppTheme"
//
struct ThemeSettingsView: View {
    @Environment(AppTheme.self) private var theme: AppTheme
    @State private var red = 0.93
    @State private var green = 0.45
    @State private var blue = 0.34

    private var draftAccentColor: Color {
        Color(red: red, green: green, blue: blue)
    }

    private var draftSecondaryAccentColor: Color {
        blendedColor(base: (0.48, 0.65, 0.64), accentWeight: 0.35)
    }

    private var draftCardBackground: Color {
        blendedColor(base: (0.16, 0.22, 0.27), accentWeight: 0.18)
    }

    var body: some View {
        ZStack {
            theme.backgroundGradient
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    preview

                    VStack(spacing: 18) {
                        colorSlider("Red", value: $red, color: .red)
                        colorSlider("Green", value: $green, color: .green)
                        colorSlider("Blue", value: $blue, color: .blue)

                        Button("Reset to Default") {
                            red = 0.93
                            green = 0.45
                            blue = 0.34
                        }
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity, alignment: .trailing)

                        Button("Apply Changes") {
                            theme.red = red
                            theme.green = green
                            theme.blue = blue
                        }
                        .fontWeight(.semibold)
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(draftAccentColor, in: RoundedRectangle(cornerRadius: 10))
                        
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
        .onAppear {
            red = theme.red
            green = theme.green
            blue = theme.blue
        }
    }

    private var preview: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Live Preview")
                .font(.headline)

            HStack(spacing: 12) {
                Circle()
                    .fill(draftAccentColor)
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
            .background(draftCardBackground, in: RoundedRectangle(cornerRadius: 16))

            //This is what displays and creates the color bar preview
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    LinearGradient(
                        colors: [draftAccentColor, draftSecondaryAccentColor],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 12)
        }
        .padding()
        .background(.black.opacity(0.18), in: RoundedRectangle(cornerRadius: 18))
    }

    private func colorSlider(_ channel: String, value: Binding<Double>, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(channel)
                Spacer()
                Text("\(Int(value.wrappedValue * 255))")
                    .foregroundStyle(.white.opacity(0.75))
                    .monospacedDigit()
            }

            Slider(value: value, in: 0...1)
                .tint(color)
                .accessibilityLabel("\(channel) color")
                .accessibilityValue("\(Int(value.wrappedValue * 255))")
        }
    }

    private func blendedColor(
        base: (Double, Double, Double),
        accentWeight: Double
    ) -> Color {
        Color(
            red: base.0 * (1 - accentWeight) + red * accentWeight,
            green: base.1 * (1 - accentWeight) + green * accentWeight,
            blue: base.2 * (1 - accentWeight) + blue * accentWeight
        )
    }
}

#Preview {
    NavigationStack {
        ThemeSettingsView()
            .environment(AppTheme())
    }
}
