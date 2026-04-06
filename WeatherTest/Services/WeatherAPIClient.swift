import CoreLocation
import Foundation

enum WeatherAPIError: LocalizedError {
    case invalidResponse
    case invalidStatusCode(Int)

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Сервис погоды вернул некорректный ответ."
        case let .invalidStatusCode(statusCode):
            return "Сервис погоды временно недоступен (\(statusCode))."
        }
    }
}

final class WeatherAPIClient: WeatherServing {
    private let configuration: WeatherAPIConfiguration
    private let session: URLSession
    private let decoder = JSONDecoder()

    init(configuration: WeatherAPIConfiguration, session: URLSession = .shared) {
        self.configuration = configuration
        self.session = session
    }

    func fetchCurrent(for coordinate: CLLocationCoordinate2D) async throws -> CurrentWeatherResponse {
        try await request(
            endpoint: "current.json",
            coordinate: coordinate,
            extraQueryItems: []
        )
    }

    func fetchForecast(for coordinate: CLLocationCoordinate2D, days: Int) async throws -> ForecastResponse {
        try await request(
            endpoint: "forecast.json",
            coordinate: coordinate,
            extraQueryItems: [
                URLQueryItem(name: "days", value: String(days)),
                URLQueryItem(name: "aqi", value: "no")
            ]
        )
    }

    private func request<Response: Decodable>(
        endpoint: String,
        coordinate: CLLocationCoordinate2D,
        extraQueryItems: [URLQueryItem]
    ) async throws -> Response {
        var components = URLComponents(
            url: configuration.baseURL.appendingPathComponent(endpoint),
            resolvingAgainstBaseURL: false
        )
        components?.queryItems = [
            URLQueryItem(name: "key", value: configuration.apiKey),
            URLQueryItem(name: "q", value: coordinate.queryValue),
            URLQueryItem(name: "lang", value: configuration.languageCode)
        ] + extraQueryItems

        guard let url = components?.url else {
            throw WeatherAPIError.invalidResponse
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw WeatherAPIError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw WeatherAPIError.invalidStatusCode(httpResponse.statusCode)
        }

        return try decoder.decode(Response.self, from: data)
    }
}

private extension CLLocationCoordinate2D {
    var queryValue: String {
        String(format: "%.4f,%.4f", locale: Locale(identifier: "en_US_POSIX"), latitude, longitude)
    }
}
