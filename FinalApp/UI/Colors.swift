import SwiftUI
import Observation

@Observable
final class AppTheme {
    @ObservationIgnored private let defaults: UserDefaults

    var red: Double {
        didSet { defaults.set(red, forKey: "theme.red") }
    }
    var green: Double {
        didSet { defaults.set(green, forKey: "theme.green") }
    }
    var blue: Double {
        didSet { defaults.set(blue, forKey: "theme.blue") }
    }

    var accentColor: Color {
        Color(red: red, green: green, blue: blue)
    }

    var secondaryAccentColor: Color {
        blendedColor(
            base: (0.48, 0.65, 0.64),
            accent: (red, green, blue),
            accentWeight: 0.35
        )
    }

    var cardBackground: Color {
        blendedColor(
            base: (0.16, 0.22, 0.27),
            accent: (red, green, blue),
            accentWeight: 0.18
        )
    }

    var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                blendedColor(base: (0.15, 0.1, 0.5), accent: (red, green, blue), accentWeight: 0.25),
                blendedColor(base: (0.48, 0.10, 0.40), accent: (red, green, blue), accentWeight: 0.45)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        red = defaults.object(forKey: "theme.red") as? Double ?? 0.93
        green = defaults.object(forKey: "theme.green") as? Double ?? 0.45
        blue = defaults.object(forKey: "theme.blue") as? Double ?? 0.34
    }

    func reset() {
        red = 0.93
        green = 0.45
        blue = 0.34
    }

    private func blendedColor(
        base: (Double, Double, Double),
        accent: (Double, Double, Double),
        accentWeight: Double
    ) -> Color {
        Color(
            red: base.0 * (1 - accentWeight) + accent.0 * accentWeight,
            green: base.1 * (1 - accentWeight) + accent.1 * accentWeight,
            blue: base.2 * (1 - accentWeight) + accent.2 * accentWeight
        )
    }
}

public func InitNavTitle() {
    let appearance = UINavigationBarAppearance()
    appearance.configureWithTransparentBackground()
    
    // Set colors for both large and collapsed inline titles
    let titleColor = UIColor(Color.white)
    appearance.largeTitleTextAttributes = [.foregroundColor: titleColor]
    appearance.titleTextAttributes = [.foregroundColor: titleColor]
    
    UINavigationBar.appearance().standardAppearance = appearance
    UINavigationBar.appearance().scrollEdgeAppearance = appearance
}
