import UIKit

struct WeatherThemeAppearance {
    let backgroundColors: [UIColor]
    let heroAccent: UIColor
    let heroIconTint: UIColor
    let pillBackground: UIColor
    let pillText: UIColor
    let topGlow: UIColor
    let lowerGlow: UIColor
}

extension WeatherThemeAppearance {
    static func appearance(for theme: WeatherTheme) -> WeatherThemeAppearance {
        switch theme {
        case .clearDay:
            return clearDay
        case .cloudyDay:
            return cloudyDay
        case .rainyDay:
            return rainyDay
        case .stormDay:
            return stormDay
        case .snowyDay:
            return snowyDay
        case .clearNight:
            return clearNight
        case .cloudyNight:
            return cloudyNight
        case .rainyNight:
            return rainyNight
        case .snowyNight:
            return snowyNight
        }
    }

    static let clearDay = WeatherThemeAppearance(
        backgroundColors: [.weather(255, 227, 173), .weather(252, 245, 232), .weather(250, 242, 230)],
        heroAccent: .weather(255, 227, 110),
        heroIconTint: .weather(224, 107, 5),
        pillBackground: .weather(255, 237, 196),
        pillText: .weather(128, 89, 5),
        topGlow: .weather(255, 196, 71, alpha: 0.25),
        lowerGlow: .weather(143, 199, 245, alpha: 0.16)
    )

    static let cloudyDay = WeatherThemeAppearance(
        backgroundColors: [.weather(227, 230, 219), .weather(247, 242, 235), .weather(247, 240, 230)],
        heroAccent: .weather(250, 212, 105),
        heroIconTint: .weather(168, 107, 8),
        pillBackground: .weather(242, 232, 209),
        pillText: .weather(105, 97, 82),
        topGlow: .weather(227, 201, 130, alpha: 0.20),
        lowerGlow: .weather(161, 186, 212, alpha: 0.16)
    )

    static let rainyDay = WeatherThemeAppearance(
        backgroundColors: [.weather(217, 227, 235), .weather(240, 242, 240), .weather(245, 240, 230)],
        heroAccent: .weather(214, 232, 252),
        heroIconTint: .weather(66, 120, 176),
        pillBackground: .weather(230, 240, 252),
        pillText: .weather(71, 115, 161),
        topGlow: .weather(163, 207, 242, alpha: 0.22),
        lowerGlow: .weather(133, 176, 230, alpha: 0.14)
    )

    static let stormDay = WeatherThemeAppearance(
        backgroundColors: [.weather(209, 212, 227), .weather(235, 237, 240), .weather(242, 240, 235)],
        heroAccent: .weather(201, 212, 252),
        heroIconTint: .weather(87, 79, 171),
        pillBackground: .weather(230, 232, 250),
        pillText: .weather(92, 87, 143),
        topGlow: .weather(150, 166, 247, alpha: 0.18),
        lowerGlow: .weather(143, 153, 217, alpha: 0.12)
    )

    static let snowyDay = WeatherThemeAppearance(
        backgroundColors: [.weather(232, 242, 247), .weather(247, 250, 250), .weather(245, 242, 237)],
        heroAccent: .weather(224, 240, 255),
        heroIconTint: .weather(84, 135, 181),
        pillBackground: .weather(237, 247, 255),
        pillText: .weather(77, 122, 161),
        topGlow: .weather(196, 227, 255, alpha: 0.18),
        lowerGlow: .weather(161, 199, 240, alpha: 0.12)
    )

    static let clearNight = WeatherThemeAppearance(
        backgroundColors: [.weather(204, 214, 235), .weather(240, 240, 245), .weather(247, 242, 235)],
        heroAccent: .weather(207, 214, 250),
        heroIconTint: .weather(71, 64, 148),
        pillBackground: .weather(227, 230, 252),
        pillText: .weather(92, 87, 153),
        topGlow: .weather(150, 163, 242, alpha: 0.18),
        lowerGlow: .weather(138, 158, 224, alpha: 0.12)
    )

    static let cloudyNight = WeatherThemeAppearance(
        backgroundColors: [.weather(214, 219, 230), .weather(242, 242, 245), .weather(247, 242, 235)],
        heroAccent: .weather(214, 219, 242),
        heroIconTint: .weather(87, 97, 145),
        pillBackground: .weather(232, 235, 247),
        pillText: .weather(99, 105, 138),
        topGlow: .weather(166, 173, 227, alpha: 0.16),
        lowerGlow: .weather(156, 181, 219, alpha: 0.12)
    )

    static let rainyNight = WeatherThemeAppearance(
        backgroundColors: [.weather(214, 224, 235), .weather(240, 242, 242), .weather(245, 242, 235)],
        heroAccent: .weather(209, 230, 250),
        heroIconTint: .weather(64, 110, 158),
        pillBackground: .weather(227, 237, 250),
        pillText: .weather(71, 110, 150),
        topGlow: .weather(143, 184, 230, alpha: 0.18),
        lowerGlow: .weather(122, 158, 209, alpha: 0.12)
    )

    static let snowyNight = WeatherThemeAppearance(
        backgroundColors: [.weather(230, 240, 247), .weather(247, 250, 250), .weather(245, 242, 237)],
        heroAccent: .weather(224, 240, 255),
        heroIconTint: .weather(87, 128, 171),
        pillBackground: .weather(237, 247, 255),
        pillText: .weather(79, 117, 156),
        topGlow: .weather(196, 227, 255, alpha: 0.18),
        lowerGlow: .weather(161, 199, 240, alpha: 0.10)
    )
}

private extension UIColor {
    static func weather(_ red: CGFloat, _ green: CGFloat, _ blue: CGFloat, alpha: CGFloat = 1) -> UIColor {
        UIColor(red: red / 255, green: green / 255, blue: blue / 255, alpha: alpha)
    }
}

extension CALayer {
    var blurRadius: CGFloat {
        get { shadowRadius }
        set {
            shadowColor = backgroundColor
            shadowOpacity = 1
            shadowRadius = newValue
            shadowOffset = .zero
        }
    }
}
