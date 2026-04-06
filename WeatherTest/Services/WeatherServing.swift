import CoreLocation
import Foundation

protocol WeatherServing {
    func fetchCurrent(for coordinate: CLLocationCoordinate2D) async throws -> CurrentWeatherResponse
    func fetchForecast(for coordinate: CLLocationCoordinate2D, days: Int) async throws -> ForecastResponse
}
