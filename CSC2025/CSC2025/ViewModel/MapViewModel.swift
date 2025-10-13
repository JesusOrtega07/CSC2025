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
    
    let defaultCoordinate = CLLocationCoordinate2D(latitude: 14.89465690924782, longitude: -92.27133893940712)
    
    // Coordenadas de los estadios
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
    
    // Nuevo inicializador que acepta modo inicial
    init(initialMode: MapMode = .both) {
        self.mapMode = initialMode
    }
    
    func changeMapMode(_ mode: MapMode) {
        mapMode = mode
    }
    
    func resetCentering() {
        hasCenteredInitially = false
    }
}

enum MapMode {
    case users
    case stadiums
    case both
}

struct Estadio {
    let nombre: String
    let ciudad: String
    let coordinate: CLLocationCoordinate2D
}
