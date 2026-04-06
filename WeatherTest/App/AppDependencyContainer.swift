import UIKit

@MainActor
struct AppDependencyContainer {
    func makeRootViewController() -> UIViewController {
        let apiClient = WeatherAPIClient(configuration: .live)
        let snapshotBuilder = WeatherSnapshotBuilder()
        let weatherLoader = WeatherLoader(weatherService: apiClient, snapshotBuilder: snapshotBuilder)
        let locationService = LocationService()
        let viewModel = WeatherViewModel(weatherLoader: weatherLoader, locationProvider: locationService)

        return WeatherViewController(viewModel: viewModel)
    }
}
