import CoreLocation
import Foundation

protocol WeatherLoading {
    func loadWeather(for coordinate: CLLocationCoordinate2D) async throws -> WeatherSnapshot
}

struct WeatherLoader: WeatherLoading {
    private let weatherService: any WeatherServing
    private let snapshotBuilder: any WeatherSnapshotBuilding

    init(weatherService: any WeatherServing, snapshotBuilder: any WeatherSnapshotBuilding) {
        self.weatherService = weatherService
        self.snapshotBuilder = snapshotBuilder
    }

    func loadWeather(for coordinate: CLLocationCoordinate2D) async throws -> WeatherSnapshot {
        async let currentResponse = weatherService.fetchCurrent(for: coordinate)
        async let forecastResponse = weatherService.fetchForecast(for: coordinate, days: 3)

        let current = try await currentResponse
        let forecast = try await forecastResponse

        return snapshotBuilder.build(current: current, forecast: forecast)
    }
}
