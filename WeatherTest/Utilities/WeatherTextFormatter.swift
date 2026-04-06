import Foundation

protocol WeatherTextFormatting {
    func locationSubtitle(for location: WeatherLocationPayload) -> String
    func lastUpdatedText(for date: Date, timeZone: TimeZone) -> String
    func hourText(for date: Date, timeZone: TimeZone) -> String
    func dayTitle(for date: Date, currentDate: Date, timeZone: TimeZone) -> String
    func temperatureText(_ value: Double) -> String
    func highLowText(min: Double, max: Double) -> String
    func precipitationText(chanceOfRain: Int?) -> String?
    func roundedValue(_ value: Double) -> Int
}

struct WeatherTextFormatter: WeatherTextFormatting {
    func locationSubtitle(for location: WeatherLocationPayload) -> String {
        [location.region, location.country]
            .filter { !$0.isEmpty && $0.caseInsensitiveCompare(location.name) != .orderedSame }
            .joined(separator: ", ")
    }

    func lastUpdatedText(for date: Date, timeZone: TimeZone) -> String {
        "Обновлено \(hourText(for: date, timeZone: timeZone))"
    }

    func hourText(for date: Date, timeZone: TimeZone) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = timeZone
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }

    func dayTitle(for date: Date, currentDate: Date, timeZone: TimeZone) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone

        if calendar.isDate(date, inSameDayAs: currentDate) {
            return "Сегодня"
        }

        if let tomorrow = calendar.date(byAdding: .day, value: 1, to: currentDate),
           calendar.isDate(date, inSameDayAs: tomorrow) {
            return "Завтра"
        }

        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = timeZone
        formatter.dateFormat = "EEEE"
        return formatter.string(from: date).capitalized
    }

    func temperatureText(_ value: Double) -> String {
        let rounded = roundedValue(value)
        if rounded > 0 {
            return "+\(rounded)°"
        }

        return "\(rounded)°"
    }

    func highLowText(min: Double, max: Double) -> String {
        "↑ \(temperatureText(max))  ↓ \(temperatureText(min))"
    }

    func precipitationText(chanceOfRain: Int?) -> String? {
        guard let chanceOfRain else { return nil }
        return "Осадки \(chanceOfRain)%"
    }

    func roundedValue(_ value: Double) -> Int {
        Int(value.rounded())
    }
}
