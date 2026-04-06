import Foundation

struct WeatherSnapshot {
    let locationName: String
    let locationSubtitle: String
    let currentTemperature: String
    let currentCondition: String
    let currentHighLow: String
    let lastUpdatedText: String
    let currentSymbolName: String
    let theme: WeatherTheme
    let detailItems: [WeatherDetailItem]
    let hourlyItems: [HourlyForecastItem]
    let dailyItems: [DailyForecastItem]
}

struct WeatherDetailItem {
    let title: String
    let value: String
}

struct HourlyForecastItem: Hashable {
    let timeEpoch: Int
    let timeText: String
    let temperatureText: String
    let symbolName: String
}

struct DailyForecastItem: Hashable {
    let dateEpoch: Int
    let dayText: String
    let conditionText: String
    let symbolName: String
    let lowHighText: String
    let precipitationText: String?
}

enum WeatherTheme {
    case clearDay
    case cloudyDay
    case rainyDay
    case stormDay
    case snowyDay
    case clearNight
    case cloudyNight
    case rainyNight
    case snowyNight
}
