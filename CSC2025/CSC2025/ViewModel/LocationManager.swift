//
//  LocationManager.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//
import SwiftUI
import MapKit
import CoreLocation
internal import Combine

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let locationManager = CLLocationManager()
    
    @Published var userLocation: CLLocationCoordinate2D?
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.distanceFilter = 10 // Reducido para mayor sensibilidad
    }
    
    func requestLocationPermission() {
        let status = locationManager.authorizationStatus
        
        switch status {
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            startUpdatingLocation()
        case .denied, .restricted:
            print("❌ Permiso de ubicación denegado")
        @unknown default:
            break
        }
    }
    
    func startUpdatingLocation() {
        print("🚀 Iniciando actualizaciones de ubicación...")
        locationManager.startUpdatingLocation()
    }
    
    func stopUpdatingLocation() {
        locationManager.stopUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        print("📍 Ubicación obtenida: \(location.coordinate.latitude), \(location.coordinate.longitude)")
        
        // Actualizamos siempre la ubicación
        userLocation = location.coordinate
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("❌ Error de ubicación: \(error.localizedDescription)")
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        print("🔐 Estado de autorización: \(manager.authorizationStatus.rawValue)")
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            print("✅ Permiso concedido, iniciando ubicación...")
            startUpdatingLocation()
        case .denied, .restricted:
            print("❌ Permiso de ubicación denegado")
        case .notDetermined:
            print("⏳ Permiso no determinado, solicitando...")
            locationManager.requestWhenInUseAuthorization()
        @unknown default:
            break
        }
    }
}
