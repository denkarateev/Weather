import CoreLocation
import Foundation

@MainActor
protocol UserLocationProviding: AnyObject {
    func requestCoordinate() async -> CLLocationCoordinate2D
}

@MainActor
final class LocationService: NSObject, UserLocationProviding {
    private let fallbackCoordinate = CLLocationCoordinate2D(latitude: 55.7558, longitude: 37.6176)
    private let manager = CLLocationManager()
    private var continuation: CheckedContinuation<CLLocationCoordinate2D, Never>?
    private var hasRequestedLocation = false

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    func requestCoordinate() async -> CLLocationCoordinate2D {
        return await withCheckedContinuation { continuation in
            self.continuation = continuation
            startLocationFlow()
        }
    }

    private func startLocationFlow() {
        switch manager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            guard !hasRequestedLocation else { return }
            hasRequestedLocation = true
            manager.requestLocation()
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .denied, .restricted:
            finish(with: fallbackCoordinate)
        @unknown default:
            finish(with: fallbackCoordinate)
        }
    }

    private func finish(with coordinate: CLLocationCoordinate2D) {
        hasRequestedLocation = false
        continuation?.resume(returning: coordinate)
        continuation = nil
    }
}

@MainActor
extension LocationService: @preconcurrency CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard continuation != nil else { return }
        startLocationFlow()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        finish(with: locations.last?.coordinate ?? fallbackCoordinate)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        finish(with: fallbackCoordinate)
    }
}
