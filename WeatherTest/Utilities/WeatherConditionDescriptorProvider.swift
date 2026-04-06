import Foundation

struct WeatherConditionDescriptor {
    let symbolName: String
    let theme: WeatherTheme
}

protocol WeatherConditionDescribing {
    func describe(code: Int, isDay: Bool) -> WeatherConditionDescriptor
}

struct WeatherConditionDescriptorProvider: WeatherConditionDescribing {
    func describe(code: Int, isDay: Bool) -> WeatherConditionDescriptor {
        WeatherConditionDescriptor(
            symbolName: symbolName(for: code, isDay: isDay),
            theme: theme(for: code, isDay: isDay)
        )
    }

    private func symbolName(for code: Int, isDay: Bool) -> String {
        switch code {
        case 1000:
            return isDay ? "sun.max.fill" : "moon.stars.fill"
        case 1003:
            return isDay ? "cloud.sun.fill" : "cloud.moon.fill"
        case 1006, 1009:
            return "cloud.fill"
        case 1030, 1135, 1147:
            return "cloud.fog.fill"
        case 1063, 1150, 1153, 1180, 1183, 1186, 1189, 1192, 1195, 1240, 1243, 1246:
            return "cloud.rain.fill"
        case 1069, 1072, 1168, 1171, 1198, 1201, 1204, 1207, 1249, 1252:
            return "cloud.sleet.fill"
        case 1066, 1114, 1117, 1210, 1213, 1216, 1219, 1222, 1225, 1237, 1255, 1258, 1261, 1264:
            return "snowflake"
        case 1087, 1273, 1276:
            return "cloud.bolt.rain.fill"
        case 1279, 1282:
            return "cloud.snow.fill"
        default:
            return "cloud.fill"
        }
    }

    private func theme(for code: Int, isDay: Bool) -> WeatherTheme {
        switch code {
        case 1000:
            return isDay ? .clearDay : .clearNight
        case 1003, 1006, 1009, 1030, 1135, 1147:
            return isDay ? .cloudyDay : .cloudyNight
        case 1066, 1114, 1117, 1210, 1213, 1216, 1219, 1222, 1225, 1237, 1255, 1258, 1261, 1264, 1279, 1282:
            return isDay ? .snowyDay : .snowyNight
        case 1087, 1273, 1276:
            return .stormDay
        default:
            return isDay ? .rainyDay : .rainyNight
        }
    }
}
