//
//  IntegratedMapView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import SwiftUI
import MapKit

struct IntegratedMapView: UIViewRepresentable {
    var coordinate: CLLocationCoordinate2D
    var showUserLocation: Bool = true
    @Binding var hasCenteredInitially: Bool
    var estadios: [Estadio] = []
    var users: [User] = []
    var currentUserImageName: String = "user1"
    var mapMode: MapMode = .both
    
    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.showsUserLocation = false
        mapView.delegate = context.coordinator
    
        mapView.isScrollEnabled = true
        mapView.isZoomEnabled = true
        mapView.isRotateEnabled = true
        mapView.isPitchEnabled = true
        mapView.showsCompass = true
        mapView.showsScale = true
        
        return mapView
    }
    
    func updateUIView(_ uiView: MKMapView, context: Context) {
        updateAnnotations(on: uiView)

        let isValidCoordinate = coordinate.latitude != 0 && coordinate.longitude != 0
        
        if !hasCenteredInitially && isValidCoordinate {
            centerMap(on: uiView, coordinate: coordinate)
            hasCenteredInitially = true
        }
        
        context.coordinator.currentUserImageName = currentUserImageName
        context.coordinator.mapMode = mapMode
    }
    
    private func updateAnnotations(on mapView: MKMapView) {
        mapView.removeAnnotations(mapView.annotations)
        
        if showUserLocation {
            let userAnnotation = UserAnnotation(
                coordinate: coordinate,
                user: User(
                    name: "Yo",
                    profileIconName: currentUserImageName,
                    email: "",
                    password: "",
                    hasDisability: false,
                    nationality: .mexican,
                    disabilities: [],
                    language: .spanish,
                    coordenadas: (coordinate.latitude, coordinate.longitude)
                ),
                isCurrentUser: true
            )
            mapView.addAnnotation(userAnnotation)
        }
        
        switch mapMode {
        case .users, .both:
            for user in users {
                let userCoordinate = CLLocationCoordinate2D(
                    latitude: user.coordenadas.lat,
                    longitude: user.coordenadas.lon
                )
                
                let userAnnotation = UserAnnotation(
                    coordinate: userCoordinate,
                    user: user,
                    isCurrentUser: false
                )
                mapView.addAnnotation(userAnnotation)
            }
        default:
            break
        }
        
        switch mapMode {
        case .stadiums, .both:
            for estadio in estadios {
                let estadioAnnotation = EstadioAnnotation(
                    coordinate: estadio.coordinate,
                    estadio: estadio
                )
                mapView.addAnnotation(estadioAnnotation)
            }
        default:
            break
        }
    }
    
    private func centerMap(on mapView: MKMapView, coordinate: CLLocationCoordinate2D) {
        var coordinates = [coordinate]
        
        if mapMode == .users || mapMode == .both {
            coordinates.append(contentsOf: users.map {
                CLLocationCoordinate2D(latitude: $0.coordenadas.lat, longitude: $0.coordenadas.lon)
            })
        }
        
        if mapMode == .stadiums || mapMode == .both {
            coordinates.append(contentsOf: estadios.map { $0.coordinate })
        }
        
        guard !coordinates.isEmpty else { return }
        
        var minLat = coordinates[0].latitude
        var maxLat = coordinates[0].latitude
        var minLon = coordinates[0].longitude
        var maxLon = coordinates[0].longitude
        
        for coordinate in coordinates {
            minLat = min(minLat, coordinate.latitude)
            maxLat = max(maxLat, coordinate.latitude)
            minLon = min(minLon, coordinate.longitude)
            maxLon = max(maxLon, coordinate.longitude)
        }
        
        let center = CLLocationCoordinate2D(
            latitude: (minLat + maxLat) / 2,
            longitude: (minLon + maxLon) / 2
        )
        
        let span = MKCoordinateSpan(
            latitudeDelta: max((maxLat - minLat) * 1.5, 0.05),
            longitudeDelta: max((maxLon - minLon) * 1.5, 0.05)
        )
        
        let region = MKCoordinateRegion(center: center, span: span)
        mapView.setRegion(region, animated: true)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(currentUserImageName: currentUserImageName, mapMode: mapMode)
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        var currentUserImageName: String
        var mapMode: MapMode
        
        init(currentUserImageName: String = "user1", mapMode: MapMode = .both) {
            self.currentUserImageName = currentUserImageName
            self.mapMode = mapMode
        }
        
        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            if let userAnnotation = annotation as? UserAnnotation, userAnnotation.isCurrentUser {
                let identifier = "CurrentUserAnnotation"
                var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
                
                if annotationView == nil {
                    annotationView = CurrentUserAnnotationView(
                        annotation: annotation,
                        reuseIdentifier: identifier,
                        userImageName: currentUserImageName
                    )
                    annotationView?.canShowCallout = true
                } else {
                    annotationView?.annotation = annotation
                    if let currentUserView = annotationView as? CurrentUserAnnotationView {
                        currentUserView.updateImage(currentUserImageName)
                    }
                }
                return annotationView
            }
            else if let userAnnotation = annotation as? UserAnnotation {
                let identifier = "UserAnnotation"
                var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
                
                if annotationView == nil {
                    annotationView = UserAnnotationView(
                        annotation: annotation,
                        reuseIdentifier: identifier,
                        user: userAnnotation.user
                    )
                    annotationView?.canShowCallout = true
                } else {
                    annotationView?.annotation = annotation
                    if let userView = annotationView as? UserAnnotationView {
                        userView.updateUser(userAnnotation.user)
                    }
                }
                return annotationView
            }
            else if let estadioAnnotation = annotation as? EstadioAnnotation {
                let identifier = "EstadioAnnotation"
                var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
                
                if annotationView == nil {
                    annotationView = EstadioAnnotationView(
                        annotation: annotation,
                        reuseIdentifier: identifier,
                        estadio: estadioAnnotation.estadio
                    )
                    annotationView?.canShowCallout = true
                } else {
                    annotationView?.annotation = annotation
                }
                return annotationView
            }
            
            return nil
        }
        
        func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
            if let userAnnotation = view.annotation as? UserAnnotation {
                print("Usuario seleccionado: \(userAnnotation.user.name)")
            } else if let estadioAnnotation = view.annotation as? EstadioAnnotation {
                print("Estadio seleccionado: \(estadioAnnotation.estadio.nombre)")
            }
        }
    }
}
