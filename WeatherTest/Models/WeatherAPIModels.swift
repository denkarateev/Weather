import Foundation

struct CurrentWeatherResponse: Decodable {
    let location: WeatherLocationPayload
    let current: CurrentConditionsPayload
}

struct ForecastResponse: Decodable {
    let location: WeatherLocationPayload
    let forecast: ForecastPayload
}

struct WeatherLocationPayload: Decodable {
    let name: String
    let region: String
    let country: String
    let timeZoneID: String
    let localtimeEpoch: Int
    let localtime: String

    enum CodingKeys: String, CodingKey {
        case name
        case region
        case country
        case localtime
        case localtimeEpoch = "localtime_epoch"
        case timeZoneID = "tz_id"
    }
}

struct CurrentConditionsPayload: Decodable {
    let tempC: Double
    let feelsLikeC: Double
    let windKph: Double
    let humidity: Int
    let pressureMb: Double
    let isDay: Int
    let condition: ConditionPayload

    enum CodingKeys: String, CodingKey {
        case condition
        case humidity
        case isDay = "is_day"
        case pressureMb = "pressure_mb"
        case tempC = "temp_c"
        case feelsLikeC = "feelslike_c"
        case windKph = "wind_kph"
    }
}

struct ForecastPayload: Decodable {
    let forecastDays: [ForecastDayPayload]

    enum CodingKeys: String, CodingKey {
        case forecastDays = "forecastday"
    }
}

struct ForecastDayPayload: Decodable {
    let date: String
    let dateEpoch: Int
    let day: DaySummaryPayload
    let hour: [HourForecastPayload]

    enum CodingKeys: String, CodingKey {
        case date
        case day
        case hour
        case dateEpoch = "date_epoch"
    }
}

struct DaySummaryPayload: Decodable {
    let maxTempC: Double
    let minTempC: Double
    let chanceOfRain: Int?
    let condition: ConditionPayload

    enum CodingKeys: String, CodingKey {
        case condition
        case maxTempC = "maxtemp_c"
        case minTempC = "mintemp_c"
        case chanceOfRain = "daily_chance_of_rain"
    }
}

struct HourForecastPayload: Decodable {
    let timeEpoch: Int
    let tempC: Double
    let isDay: Int
    let chanceOfRain: Int?
    let condition: ConditionPayload

    enum CodingKeys: String, CodingKey {
        case condition
        case timeEpoch = "time_epoch"
        case tempC = "temp_c"
        case isDay = "is_day"
        case chanceOfRain = "chance_of_rain"
    }
}

struct ConditionPayload: Decodable {
    let text: String
    let code: Int
}
