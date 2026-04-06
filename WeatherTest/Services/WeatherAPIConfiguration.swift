import Foundation

struct WeatherAPIConfiguration {
    let apiKey: String
    let baseURL: URL
    let languageCode: String
}

extension WeatherAPIConfiguration {
    static let live = WeatherAPIConfiguration(
        apiKey: "fa8b3df74d4042b9aa7135114252304",
        baseURL: URL(string: "https://api.weatherapi.com/v1")!,
        languageCode: "ru"
    )
}
