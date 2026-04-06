import Foundation
import XCTest
@testable import WeatherTest

final class WeatherSnapshotBuilderTests: XCTestCase {
    func testBuilderKeepsRemainingHoursOfTodayAndAllTomorrow() throws {
        let builder = WeatherSnapshotBuilder()
        let timeZone = try XCTUnwrap(TimeZone(identifier: "Europe/Moscow"))
        let currentDate = makeDate(year: 2026, month: 4, day: 6, hour: 14, minute: 25, timeZone: timeZone)
        let location = makeLocation(localtimeEpoch: Int(currentDate.timeIntervalSince1970))
        let forecast = makeForecast(baseDate: currentDate, timeZone: timeZone)

        let snapshot = builder.build(
            current: CurrentWeatherResponse(location: location, current: makeCurrentConditions()),
            forecast: ForecastResponse(location: location, forecast: forecast)
        )

        XCTAssertEqual(snapshot.hourlyItems.count, 34)
        XCTAssertEqual(snapshot.hourlyItems.first?.timeText, "14:00")
        XCTAssertEqual(snapshot.hourlyItems.last?.timeText, "23:00")
    }

    func testBuilderProducesThreeDailyRowsWithRelativeTitles() throws {
        let builder = WeatherSnapshotBuilder()
        let timeZone = try XCTUnwrap(TimeZone(identifier: "Europe/Moscow"))
        let currentDate = makeDate(year: 2026, month: 4, day: 6, hour: 9, minute: 10, timeZone: timeZone)
        let location = makeLocation(localtimeEpoch: Int(currentDate.timeIntervalSince1970))
        let forecast = makeForecast(baseDate: currentDate, timeZone: timeZone)

        let snapshot = builder.build(
            current: CurrentWeatherResponse(location: location, current: makeCurrentConditions()),
            forecast: ForecastResponse(location: location, forecast: forecast)
        )

        XCTAssertEqual(snapshot.dailyItems.count, 3)
        XCTAssertEqual(snapshot.dailyItems[0].dayText, "Сегодня")
        XCTAssertEqual(snapshot.dailyItems[1].dayText, "Завтра")
        XCTAssertEqual(snapshot.dailyItems[2].dayText, "Среда")
    }

    private func makeLocation(localtimeEpoch: Int) -> WeatherLocationPayload {
        WeatherLocationPayload(
            name: "Москва",
            region: "Moscow City",
            country: "Russia",
            timeZoneID: "Europe/Moscow",
            localtimeEpoch: localtimeEpoch,
            localtime: ""
        )
    }

    private func makeCurrentConditions() -> CurrentConditionsPayload {
        CurrentConditionsPayload(
            tempC: 15.4,
            feelsLikeC: 14.1,
            windKph: 18.0,
            humidity: 52,
            pressureMb: 1012.3,
            isDay: 1,
            condition: ConditionPayload(text: "Переменная облачность", code: 1003)
        )
    }

    private func makeForecast(baseDate: Date, timeZone: TimeZone) -> ForecastPayload {
        ForecastPayload(
            forecastDays: [
                makeForecastDay(offset: 0, baseDate: baseDate, timeZone: timeZone, max: 17, min: 8, conditionCode: 1003),
                makeForecastDay(offset: 1, baseDate: baseDate, timeZone: timeZone, max: 18, min: 9, conditionCode: 1183),
                makeForecastDay(offset: 2, baseDate: baseDate, timeZone: timeZone, max: 12, min: 5, conditionCode: 1006)
            ]
        )
    }

    private func makeForecastDay(
        offset: Int,
        baseDate: Date,
        timeZone: TimeZone,
        max: Double,
        min: Double,
        conditionCode: Int
    ) -> ForecastDayPayload {
        let dayDate = Calendar(identifier: .gregorian).date(byAdding: .day, value: offset, to: baseDate)!
        let hours = (0..<24).map { hour in
            HourForecastPayload(
                timeEpoch: Int(makeDate(from: dayDate, hour: hour, timeZone: timeZone).timeIntervalSince1970),
                tempC: min + Double(hour) * 0.4,
                isDay: (6..<21).contains(hour) ? 1 : 0,
                chanceOfRain: offset == 1 ? 65 : 20,
                condition: ConditionPayload(text: offset == 1 ? "Небольшой дождь" : "Облачно", code: conditionCode)
            )
        }

        return ForecastDayPayload(
            date: "",
            dateEpoch: Int(makeDate(from: dayDate, hour: 0, timeZone: timeZone).timeIntervalSince1970),
            day: DaySummaryPayload(
                maxTempC: max,
                minTempC: min,
                chanceOfRain: offset == 1 ? 65 : 20,
                condition: ConditionPayload(text: offset == 1 ? "Небольшой дождь" : "Облачно", code: conditionCode)
            ),
            hour: hours
        )
    }

    private func makeDate(year: Int, month: Int, day: Int, hour: Int, minute: Int, timeZone: TimeZone) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone

        return calendar.date(from: DateComponents(
            timeZone: timeZone,
            year: year,
            month: month,
            day: day,
            hour: hour,
            minute: minute
        ))!
    }

    private func makeDate(from date: Date, hour: Int, timeZone: TimeZone) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone

        let components = calendar.dateComponents([.year, .month, .day], from: date)
        return calendar.date(from: DateComponents(
            timeZone: timeZone,
            year: components.year,
            month: components.month,
            day: components.day,
            hour: hour
        ))!
    }
}
