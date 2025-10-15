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
    var groups: [GroupModel] = []
    var currentUserImageName: String = "user1"
    var mapMode: MapMode = .both
    var onGroupSelected: ((GroupModel?) -> Void)?
    
    @Binding var selectedGroup: GroupModel?
    @Binding var route: MKRoute?
    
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
        updateRoute(on: uiView)

        let isValidCoordinate = coordinate.latitude != 0 && coordinate.longitude != 0
        
        if !hasCenteredInitially && isValidCoordinate {
            centerMap(on: uiView, coordinate: coordinate)
            hasCenteredInitially = true
        }
        
        context.coordinator.currentUserImageName = currentUserImageName
        context.coordinator.mapMode = mapMode
        context.coordinator.onGroupSelected = onGroupSelected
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
                    language: .spanish
                ),
                isCurrentUser: true
            )
            mapView.addAnnotation(userAnnotation)
        }
        
        switch mapMode {
        case .groups, .both:
            for group in groups {
                let groupCoordinate = CLLocationCoordinate2D(
                    latitude: group.coordenadas.lat,
                    longitude: group.coordenadas.lon
                )
                
                let groupAnnotation = GroupAnnotation(
                    coordinate: groupCoordinate,
                    group: group
                )
                mapView.addAnnotation(groupAnnotation)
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
    
    private func updateRoute(on mapView: MKMapView) {
        mapView.removeOverlays(mapView.overlays)
        
        if let route = route {
            mapView.addOverlay(route.polyline)
            
            let padding = UIEdgeInsets(top: 50, left: 50, bottom: 50, right: 50)
            mapView.setVisibleMapRect(route.polyline.boundingMapRect, edgePadding: padding, animated: true)
        }
    }
    
    private func centerMap(on mapView: MKMapView, coordinate: CLLocationCoordinate2D) {
        var coordinates = [coordinate]
        
        if mapMode == .groups || mapMode == .both {
            coordinates.append(contentsOf: groups.map {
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
        Coordinator(
            currentUserImageName: currentUserImageName,
            mapMode: mapMode,
            onGroupSelected: onGroupSelected
        )
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        var currentUserImageName: String
        var mapMode: MapMode
        var onGroupSelected: ((GroupModel?) -> Void)?
        private var lastSelectedGroup: GroupModel?
        
        init(currentUserImageName: String = "user1", mapMode: MapMode = .both, onGroupSelected: ((GroupModel?) -> Void)? = nil) {
            self.currentUserImageName = currentUserImageName
            self.mapMode = mapMode
            self.onGroupSelected = onGroupSelected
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
            else if let groupAnnotation = annotation as? GroupAnnotation {
                let identifier = "GroupAnnotation"
                var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
                
                if annotationView == nil {
                    annotationView = GroupAnnotationView(
                        annotation: annotation,
                        reuseIdentifier: identifier,
                        group: groupAnnotation.group
                    )
                    annotationView?.canShowCallout = true
                } else {
                    annotationView?.annotation = annotation
                    if let groupView = annotationView as? GroupAnnotationView {
                        groupView.updateGroup(groupAnnotation.group)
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
        
        func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
            if let polyline = overlay as? MKPolyline {
                let renderer = MKPolylineRenderer(polyline: polyline)
                renderer.strokeColor = .blue
                renderer.lineWidth = 5
                renderer.alpha = 0.7
                return renderer
            }
            return MKOverlayRenderer(overlay: overlay)
        }
        
        func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
            if let groupAnnotation = view.annotation as? GroupAnnotation {
                print("Grupo seleccionado: \(groupAnnotation.group.name)")
             
                if lastSelectedGroup?.id != groupAnnotation.group.id {
                    lastSelectedGroup = groupAnnotation.group
                    DispatchQueue.main.async {
                        self.onGroupSelected?(groupAnnotation.group)
                    }
                }
            } else if let estadioAnnotation = view.annotation as? EstadioAnnotation {
                print("Estadio seleccionado: \(estadioAnnotation.estadio.nombre)")
            } else if view.annotation is UserAnnotation {
                
            }
        }
        
        func mapView(_ mapView: MKMapView, didDeselect view: MKAnnotationView) {
            if view.annotation is GroupAnnotation {
                print("Grupo deseleccionado")
            }
        }
        
        func mapView(_ mapView: MKMapView, regionWillChangeAnimated animated: Bool) {
            if !mapView.selectedAnnotations.isEmpty {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    if mapView.selectedAnnotations.isEmpty {
                        print("Deseleccionando grupo")
                        self.lastSelectedGroup = nil
                        self.onGroupSelected?(nil)
                    }
                }
            }
        }
    }
}
