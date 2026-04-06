import Foundation

protocol WeatherSnapshotBuilding {
    func build(current: CurrentWeatherResponse, forecast: ForecastResponse) -> WeatherSnapshot
}

struct WeatherSnapshotBuilder: WeatherSnapshotBuilding {
    private let textFormatter: any WeatherTextFormatting
    private let conditionDescriptorProvider: any WeatherConditionDescribing

    init(
        textFormatter: any WeatherTextFormatting = WeatherTextFormatter(),
        conditionDescriptorProvider: any WeatherConditionDescribing = WeatherConditionDescriptorProvider()
    ) {
        self.textFormatter = textFormatter
        self.conditionDescriptorProvider = conditionDescriptorProvider
    }

    func build(current: CurrentWeatherResponse, forecast: ForecastResponse) -> WeatherSnapshot {
        let timeZone = TimeZone(identifier: current.location.timeZoneID) ?? .current
        let currentDate = Date(timeIntervalSince1970: TimeInterval(current.location.localtimeEpoch))
        let currentDescriptor = conditionDescriptorProvider.describe(
            code: current.current.condition.code,
            isDay: current.current.isDay == 1
        )
        let todaySummary = forecast.forecast.forecastDays.first?.day

        return WeatherSnapshot(
            locationName: current.location.name,
            locationSubtitle: textFormatter.locationSubtitle(for: current.location),
            currentTemperature: textFormatter.temperatureText(current.current.tempC),
            currentCondition: current.current.condition.text,
            currentHighLow: textFormatter.highLowText(
                min: todaySummary?.minTempC ?? current.current.tempC,
                max: todaySummary?.maxTempC ?? current.current.tempC
            ),
            lastUpdatedText: textFormatter.lastUpdatedText(for: currentDate, timeZone: timeZone),
            currentSymbolName: currentDescriptor.symbolName,
            theme: currentDescriptor.theme,
            detailItems: makeDetailItems(from: current.current),
            hourlyItems: makeHourlyItems(
                from: forecast.forecast.forecastDays,
                currentDate: currentDate,
                timeZone: timeZone
            ),
            dailyItems: makeDailyItems(
                from: forecast.forecast.forecastDays,
                currentDate: currentDate,
                timeZone: timeZone
            )
        )
    }

    private func makeDetailItems(from conditions: CurrentConditionsPayload) -> [WeatherDetailItem] {
        [
            WeatherDetailItem(title: "Ощущается", value: textFormatter.temperatureText(conditions.feelsLikeC)),
            WeatherDetailItem(title: "Ветер", value: "\(textFormatter.roundedValue(conditions.windKph)) км/ч"),
            WeatherDetailItem(title: "Влажность", value: "\(conditions.humidity)%"),
            WeatherDetailItem(title: "Давление", value: "\(textFormatter.roundedValue(conditions.pressureMb)) мбар")
        ]
    }

    private func makeHourlyItems(
        from forecastDays: [ForecastDayPayload],
        currentDate: Date,
        timeZone: TimeZone
    ) -> [HourlyForecastItem] {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone

        let currentHourStart = calendar.dateInterval(of: .hour, for: currentDate)?.start ?? currentDate
        let relevantHours = Array(forecastDays.prefix(2)).flatMap(\.hour)

        return relevantHours
            .filter { Date(timeIntervalSince1970: TimeInterval($0.timeEpoch)) >= currentHourStart }
            .map { hour in
                let date = Date(timeIntervalSince1970: TimeInterval(hour.timeEpoch))
                let descriptor = conditionDescriptorProvider.describe(
                    code: hour.condition.code,
                    isDay: hour.isDay == 1
                )

                return HourlyForecastItem(
                    timeEpoch: hour.timeEpoch,
                    timeText: textFormatter.hourText(for: date, timeZone: timeZone),
                    temperatureText: textFormatter.temperatureText(hour.tempC),
                    symbolName: descriptor.symbolName
                )
            }
    }

    private func makeDailyItems(
        from forecastDays: [ForecastDayPayload],
        currentDate: Date,
        timeZone: TimeZone
    ) -> [DailyForecastItem] {
        forecastDays.map { forecastDay in
            let date = Date(timeIntervalSince1970: TimeInterval(forecastDay.dateEpoch))
            let descriptor = conditionDescriptorProvider.describe(code: forecastDay.day.condition.code, isDay: true)

            return DailyForecastItem(
                dateEpoch: forecastDay.dateEpoch,
                dayText: textFormatter.dayTitle(for: date, currentDate: currentDate, timeZone: timeZone),
                conditionText: forecastDay.day.condition.text,
                symbolName: descriptor.symbolName,
                lowHighText: textFormatter.highLowText(min: forecastDay.day.minTempC, max: forecastDay.day.maxTempC),
                precipitationText: textFormatter.precipitationText(chanceOfRain: forecastDay.day.chanceOfRain)
            )
        }
    }
}
