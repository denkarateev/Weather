import Foundation

enum WeatherViewState {
    case idle
    case loading
    case content(WeatherSnapshot)
    case error(String)
}

@MainActor
final class WeatherViewModel {
    var onStateChange: ((WeatherViewState) -> Void)?

    private let weatherLoader: WeatherLoading
    private let locationProvider: UserLocationProviding
    private var loadTask: Task<Void, Never>?

    init(weatherLoader: WeatherLoading, locationProvider: UserLocationProviding) {
        self.weatherLoader = weatherLoader
        self.locationProvider = locationProvider
    }

    func loadWeather() {
        loadTask?.cancel()
        onStateChange?(.loading)

        loadTask = Task { [weak self] in
            await self?.performLoad()
        }
    }

    deinit {
        loadTask?.cancel()
    }

    private func performLoad() async {
        let coordinate = await locationProvider.requestCoordinate()

        do {
            let snapshot = try await weatherLoader.loadWeather(for: coordinate)
            guard !Task.isCancelled else { return }
            onStateChange?(.content(snapshot))
        } catch {
            guard !Task.isCancelled else { return }
            onStateChange?(.error(message(for: error)))
        }
    }

    private func message(for error: Error) -> String {
        if let localizedError = error as? LocalizedError, let description = localizedError.errorDescription {
            return description
        }

        return "Не удалось загрузить прогноз. Проверьте интернет и попробуйте еще раз."
    }
}
