//
//  MapView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//
import SwiftUI
import MapKit

struct MapView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var hasCenteredInitially = false
    
    private let defaultCoordinate = CLLocationCoordinate2D(latitude: 0, longitude: 0)
    
    var body: some View {
        ZStack {
            Map3DView(
                coordinate: locationManager.userLocation ?? defaultCoordinate,
                showUserLocation: locationManager.userLocation != nil,
                hasCenteredInitially: $hasCenteredInitially
            )
            .edgesIgnoringSafeArea(.all)
            
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        if let userLocation = locationManager.userLocation {
                            hasCenteredInitially = false
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                hasCenteredInitially = false
                            }
                        }
                    }) {
                        Image(systemName: "location.fill")
                            .foregroundColor(.white)
                            .frame(width: 50, height: 50)
                            .background(Color.blue)
                            .clipShape(Circle())
                            .shadow(radius: 4)
                    }
                    .padding(.trailing, 20)
                    .padding(.bottom, 30)
                }
            }
        }
        .onAppear {
            print("🎯 MapView apareció, solicitando ubicación...")
            locationManager.requestLocationPermission()
        }
        .onChange(of: locationManager.userLocation != nil) { hasLocation in
            if hasLocation && !hasCenteredInitially {
                print("🎯 Primera ubicación obtenida, centrando mapa...")
                hasCenteredInitially = false
            }
        }
    }
}

// MARK: - AuraAnnotationView para mostrar el CustomUserProfile en el mapa
class AuraAnnotationView: MKAnnotationView {
    private var hostingController: UIHostingController<CustomUserProfile>?
    
    override init(annotation: MKAnnotation?, reuseIdentifier: String?) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 80, height: 80)
        self.backgroundColor = .clear
        setupAuraView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupAuraView()
    }
    
    private func setupAuraView() {
        let auraProfile = CustomUserProfile(
            style: .auraProfile(
                imageName: "memoji6",
                auraColors: [.blue, .purple, .cyan],
                size: 40
            )
        )
        
        let hostingController = UIHostingController(rootView: auraProfile)
        hostingController.view.backgroundColor = .clear
        hostingController.view.frame = self.bounds
        
        self.addSubview(hostingController.view)
        self.hostingController = hostingController
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupAuraView()
    }
}

struct Map3DView: UIViewRepresentable {
    var coordinate: CLLocationCoordinate2D
    var showUserLocation: Bool = true
    @Binding var hasCenteredInitially: Bool
    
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
            print("🗺️ Centrando mapa en: \(coordinate.latitude), \(coordinate.longitude)")
            centerMap(on: uiView, coordinate: coordinate)
            hasCenteredInitially = true
        }
    }
    
    private func updateAnnotations(on mapView: MKMapView) {
        mapView.removeAnnotations(mapView.annotations)
        
        if showUserLocation {
            let userAnnotation = MKPointAnnotation()
            userAnnotation.coordinate = coordinate
            userAnnotation.title = "Mi Ubicación Actual"
            mapView.addAnnotation(userAnnotation)
        }
    }
    
    private func centerMap(on mapView: MKMapView, coordinate: CLLocationCoordinate2D) {
        let camera = MKMapCamera(
            lookingAtCenter: coordinate,
            fromDistance: 1000,
            pitch: 60,
            heading: 0
        )
        mapView.setCamera(camera, animated: true)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            guard !annotation.isKind(of: MKUserLocation.self) else {
                return nil
            }
            
            let identifier = "AuraAnnotation"
            var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
            
            if annotationView == nil {
                annotationView = AuraAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                annotationView?.canShowCallout = true
            } else {
                annotationView?.annotation = annotation
            }
            
            return annotationView
        }
    }
}

#Preview {
    MapView()
}
