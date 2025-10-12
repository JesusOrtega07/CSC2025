//
//  MapView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//
import SwiftUI
import MapKit

struct MapView: View {
    @EnvironmentObject var userManager: UserManager
    @StateObject private var locationManager = LocationManager()
    @State private var hasCenteredInitially = false
    
    private let defaultCoordinate = CLLocationCoordinate2D(latitude: 14.89465690924782, longitude: -92.27133893940712)
    
    // Coordenadas de los 3 estadios
    private let estadios: [Estadio] = [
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
    
    var body: some View {
        ZStack {
            Map3DView(
                coordinate: locationManager.userLocation ?? defaultCoordinate,
                showUserLocation: locationManager.userLocation != nil,
                hasCenteredInitially: $hasCenteredInitially,
                estadios: estadios,
                userImageName: userManager.currentUser?.profileIconName ?? "user2" // Usar imagen del usuario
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
                    .padding(.bottom, 60)
                }
            }
        }
        .onAppear {
            locationManager.requestLocationPermission()
        }
        .onChange(of: locationManager.userLocation != nil) { hasLocation in
            if hasLocation && !hasCenteredInitially {
                hasCenteredInitially = false
            }
        }
    }
}

// Modelo para los estadios
struct Estadio {
    let nombre: String
    let ciudad: String
    let coordinate: CLLocationCoordinate2D
}

// MARK: - AuraAnnotationView para mostrar el CustomUserProfile en el mapa
class AuraAnnotationView: MKAnnotationView {
    private var hostingController: UIHostingController<CustomUserProfile>?
    private var currentImageName: String
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, userImageName: String = "user2") {
        self.currentImageName = userImageName
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 80, height: 80)
        self.backgroundColor = .clear
        setupAuraView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        self.currentImageName = "user2"
        super.init(coder: aDecoder)
        setupAuraView()
    }
    
    private func setupAuraView() {
        let auraProfile = CustomUserProfile(
            style: .auraProfile(
                imageName: currentImageName,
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
    
    func updateImage(_ imageName: String) {
        currentImageName = imageName
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupAuraView()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupAuraView()
    }
}

// MARK: - EstadioAnnotationView para mostrar los estadios
class EstadioAnnotationView: MKAnnotationView {
    override init(annotation: MKAnnotation?, reuseIdentifier: String?) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 50, height: 50)
        self.backgroundColor = .clear
        setupEstadioView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupEstadioView()
    }
    
    private func setupEstadioView() {
        let imageView = UIImageView(
            image: UIImage(systemName: "soccerball")?
                .withTintColor(.red, renderingMode: .alwaysOriginal)
        )
        imageView.frame = self.bounds
        imageView.contentMode = .scaleAspectFit
        self.addSubview(imageView)
    }
}

struct Map3DView: UIViewRepresentable {
    var coordinate: CLLocationCoordinate2D
    var showUserLocation: Bool = true
    @Binding var hasCenteredInitially: Bool
    var estadios: [Estadio] = []
    var userImageName: String = "user2" // Nueva propiedad para la imagen del usuario
    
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
        
        // Actualizar el coordinator con la nueva imagen del usuario
        context.coordinator.userImageName = userImageName
    }
    
    private func updateAnnotations(on mapView: MKMapView) {
        mapView.removeAnnotations(mapView.annotations)
        
        // Agregar annotation del usuario
        if showUserLocation {
            let userAnnotation = MKPointAnnotation()
            userAnnotation.coordinate = coordinate
            userAnnotation.title = "Mi Ubicación Actual"
            mapView.addAnnotation(userAnnotation)
        }
        
        // Agregar annotations de los estadios
        for estadio in estadios {
            let estadioAnnotation = MKPointAnnotation()
            estadioAnnotation.coordinate = estadio.coordinate
            estadioAnnotation.title = estadio.nombre
            estadioAnnotation.subtitle = estadio.ciudad
            mapView.addAnnotation(estadioAnnotation)
        }
    }
    
    private func centerMap(on mapView: MKMapView, coordinate: CLLocationCoordinate2D) {
        // Crear una región que incluya todos los puntos (usuario + estadios)
        var coordinates = [coordinate]
        coordinates.append(contentsOf: estadios.map { $0.coordinate })
        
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
            latitudeDelta: (maxLat - minLat) * 1.3, // Margen adicional
            longitudeDelta: (maxLon - minLon) * 1.3
        )
        
        let region = MKCoordinateRegion(center: center, span: span)
        mapView.setRegion(region, animated: true)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(userImageName: userImageName)
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        var userImageName: String
        
        init(userImageName: String = "user2") {
            self.userImageName = userImageName
        }
        
        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            // Si es la ubicación del usuario, usar AuraAnnotationView con la imagen del usuario
            if annotation.title == "Mi Ubicación Actual" {
                let identifier = "AuraAnnotation"
                var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
                
                if annotationView == nil {
                    annotationView = AuraAnnotationView(
                        annotation: annotation,
                        reuseIdentifier: identifier,
                        userImageName: userImageName
                    )
                    annotationView?.canShowCallout = true
                } else {
                    annotationView?.annotation = annotation
                    // Actualizar la imagen si es necesario
                    if let auraView = annotationView as? AuraAnnotationView {
                        auraView.updateImage(userImageName)
                    }
                }
                
                return annotationView
            }
            // Si es un estadio, usar EstadioAnnotationView
            else {
                let identifier = "EstadioAnnotation"
                var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
                
                if annotationView == nil {
                    annotationView = EstadioAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                    annotationView?.canShowCallout = true
                } else {
                    annotationView?.annotation = annotation
                }
                
                return annotationView
            }
        }
        
        func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
            print("Annotation seleccionado: \(view.annotation?.title ?? "Desconocido")")
        }
    }
}

#Preview {
    MapView()
        .environmentObject(UserManager()) // Agregar UserManager al preview
}
