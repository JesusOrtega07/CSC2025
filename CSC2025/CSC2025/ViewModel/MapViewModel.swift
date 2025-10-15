//
//  MapViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//
import Foundation
import MapKit
internal import Combine

class MapViewModel: ObservableObject {
    @Published var mapMode: MapMode
    @Published var hasCenteredInitially = false
    @Published var selectedGroup: GroupModel?
    @Published var route: MKRoute?
    @Published var isCalculatingRoute = false
    
    let defaultCoordinate = CLLocationCoordinate2D(latitude: 14.89465690924782, longitude: -92.27133893940712)
    
    let estadios: [Estadio] = [
        Estadio(
            nombre: "Estadio Azteca",
            ciudad: "Ciudad de México",
            coordinate: CLLocationCoordinate2D(latitude: 19.3028, longitude: -99.1506)
        ),
        Estadio(
            nombre: "Estadio Guadalajara",
            ciudad: "Guadalajara",
            coordinate: CLLocationCoordinate2D(latitude: 20.6815, longitude: -103.4634)
        ),
        Estadio(
            nombre: "Estadio Monterrey",
            ciudad: "Monterrey",
            coordinate: CLLocationCoordinate2D(latitude: 25.6506, longitude: -100.2921)
        )
    ]
    
    init(initialMode: MapMode = .both) {
        self.mapMode = initialMode
    }
    
    func changeMapMode(_ mode: MapMode) {
        mapMode = mode
    }
    
    func resetCentering() {
        hasCenteredInitially = false
    }
    
    func selectGroup(_ group: GroupModel?) {
        selectedGroup = group
        route = nil
        print("ViewModel - Grupo seleccionado: \(group?.name ?? "nil")")
    }
    
    func calculateRoute(from userLocation: CLLocationCoordinate2D, to group: GroupModel) {
        guard selectedGroup?.id == group.id else { return }
        
        isCalculatingRoute = true
        
        let groupCoordinate = CLLocationCoordinate2D(
            latitude: group.coordenadas.lat,
            longitude: group.coordenadas.lon
        )
        
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: userLocation))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: groupCoordinate))
        request.transportType = .automobile
        
        let directions = MKDirections(request: request)
        
        directions.calculate { [weak self] response, error in
            DispatchQueue.main.async {
                self?.isCalculatingRoute = false
                
                if let route = response?.routes.first {
                    self?.route = route
                    print("Ruta calculada: \(route.distance) metros, \(route.expectedTravelTime) segundos")
                } else if let error = error {
                    print("Error calculando ruta: \(error.localizedDescription)")
                }
            }
        }
    }
    
    func clearRoute() {
        route = nil
    }
}

// EXTENSIÓN PARA RUTAS A COORDENADAS DIRECTAS
extension MapViewModel {
    func calculateRoute(from userLocation: CLLocationCoordinate2D, to destination: CLLocationCoordinate2D) {
        isCalculatingRoute = true
        
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: userLocation))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: destination))
        request.transportType = .automobile
        
        let directions = MKDirections(request: request)
        
        directions.calculate { [weak self] response, error in
            DispatchQueue.main.async {
                self?.isCalculatingRoute = false
                
                if let route = response?.routes.first {
                    self?.route = route
                    print("Ruta calculada al estadio: \(route.distance) metros, \(route.expectedTravelTime) segundos")
                } else if let error = error {
                    print("Error calculando ruta al estadio: \(error.localizedDescription)")
                }
            }
        }
    }
    
    func calculateRouteToEstadioAzteca(from userLocation: CLLocationCoordinate2D) {
        let estadioAztecaCoordinate = CLLocationCoordinate2D(latitude: 19.3028, longitude: -99.1506)
        calculateRoute(from: userLocation, to: estadioAztecaCoordinate)
    }
}

enum MapMode {
    case groups
    case stadiums
    case both
}

struct Estadio {
    let nombre: String
    let ciudad: String
    let coordinate: CLLocationCoordinate2D
}
