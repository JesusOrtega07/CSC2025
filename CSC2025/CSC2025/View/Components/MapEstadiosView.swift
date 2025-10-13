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
    @State private var mapMode: MapMode = .both
    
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
            IntegratedMapView(
                coordinate: locationManager.userLocation ?? defaultCoordinate,
                showUserLocation: locationManager.userLocation != nil,
                hasCenteredInitially: $hasCenteredInitially,
                estadios: estadios,
                users: userManager.defaultUsers,
                currentUserImageName: userManager.currentUser?.profileIconName ?? "user1",
                mapMode: mapMode
            ).edgesIgnoringSafeArea(.all)
            VStack {
                // Selector de modo del mapa
                HStack {
                    Spacer()
                    VStack(spacing: 10) {
                        MapModeButton(
                            title: "Usuarios",
                            systemImage: "person.2.fill",
                            isSelected: mapMode == .users,
                            action: { mapMode = .users }
                        )
                        
                        MapModeButton(
                            title: "Estadios",
                            systemImage: "soccerball",
                            isSelected: mapMode == .stadiums,
                            action: { mapMode = .stadiums }
                        )
                        
                        MapModeButton(
                            title: "Ambos",
                            systemImage: "square.grid.2x2",
                            isSelected: mapMode == .both,
                            action: { mapMode = .both }
                        )
                    }
                    .padding(.trailing, 10)
                }
                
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
                    .padding(.bottom, 150)
                }
            }
        }
        .onAppear {
            locationManager.requestLocationPermission()
        }
        .onChange(of: locationManager.userLocation) { newLocation in
            if newLocation != nil && !hasCenteredInitially {
                hasCenteredInitially = false
            }
        }
    }
}

struct Estadio {
    let nombre: String
    let ciudad: String
    let coordinate: CLLocationCoordinate2D
}
enum MapMode {
    case users
    case stadiums
    case both
}
// Botón para seleccionar modo del mapa
struct MapModeButton: View {
    let title: String
    let systemImage: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: systemImage)
                    .font(.system(size: 20))
                Text(title)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : .blue)
            .frame(width: 70, height: 60)
            .background(isSelected ? Color.blue : Color.white)
            .cornerRadius(12)
            .shadow(radius: 2)
        }
    }
}

// MARK: - IntegratedMapView que muestra usuarios y estadios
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
        
        // Actualizar el coordinator con los nuevos datos
        context.coordinator.currentUserImageName = currentUserImageName
        context.coordinator.mapMode = mapMode
    }
    
    private func updateAnnotations(on mapView: MKMapView) {
        mapView.removeAnnotations(mapView.annotations)
        
        // Agregar annotation del usuario actual (siempre visible)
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
        
        // Agregar annotations según el modo seleccionado
        switch mapMode {
        case .users, .both:
            // Agregar otros usuarios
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
            // Agregar estadios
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
        // Crear una región que incluya todos los puntos relevantes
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
            latitudeDelta: max((maxLat - minLat) * 1.5, 0.05), // Mínimo de 0.05 para que no sea demasiado pequeño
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
            // Usuario actual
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
            
            // Otros usuarios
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
            
            // Estadios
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

// MARK: - Annotations y Annotation Views

class EstadioAnnotation: NSObject, MKAnnotation {
    var coordinate: CLLocationCoordinate2D
    let estadio: Estadio
    
    var title: String? {
        return estadio.nombre
    }
    
    var subtitle: String? {
        return estadio.ciudad
    }
    
    init(coordinate: CLLocationCoordinate2D, estadio: Estadio) {
        self.coordinate = coordinate
        self.estadio = estadio
    }
}

class EstadioAnnotationView: MKAnnotationView {
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, estadio: Estadio) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 35, height: 35)
        self.backgroundColor = .clear
        setupEstadioView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupEstadioView()
    }
    
    private func setupEstadioView() {
        // Crear círculo de fondo rojo
        let circleView = UIView(frame: self.bounds)
        circleView.backgroundColor = .gray
        circleView.layer.cornerRadius = self.bounds.width / 2
        circleView.layer.masksToBounds = true
        circleView.alpha = 0.4
        
        // Crear imagen del balón de fútbol
        let imageView = UIImageView(
            image: UIImage(named: "estadio ")?
                .withTintColor(.white, renderingMode: .alwaysOriginal)
        )
        imageView.frame = self.bounds.insetBy(dx: 5, dy: 5)
        imageView.contentMode = .scaleAspectFit
        
        // Agregar sombra al annotation view
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowRadius = 3
        self.layer.shadowOpacity = 0.3
        
        // Agregar vistas
        self.addSubview(circleView)
        self.addSubview(imageView)
    }
}


class UserAnnotation: NSObject, MKAnnotation {
    var coordinate: CLLocationCoordinate2D
    let user: User
    let isCurrentUser: Bool
    
    var title: String? {
        return user.name
    }
    
    var subtitle: String? {
        return user.hasDisability ? "Con discapacidad" : "Sin discapacidad"
    }
    
    init(coordinate: CLLocationCoordinate2D, user: User, isCurrentUser: Bool) {
        self.coordinate = coordinate
        self.user = user
        self.isCurrentUser = isCurrentUser
    }
}

class CurrentUserAnnotationView: MKAnnotationView {
    private var hostingController: UIHostingController<CustomUserProfile>?
    private var currentImageName: String
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, userImageName: String = "user1") {
        self.currentImageName = userImageName
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 80, height: 80)
        self.backgroundColor = .clear
        setupAuraView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        self.currentImageName = "user1"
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

class UserAnnotationView: MKAnnotationView {
    private var hostingController: UIHostingController<CustomUserProfile>?
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, user: User) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 50, height: 50)
        self.backgroundColor = .clear
        setupCircleAvatarView(user: user)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    private func setupCircleAvatarView(user: User) {
        let circleColor = user.hasDisability ? Color.orange : Color.green
        
        let circleAvatar = CustomUserProfile(
            style: .circleAvatar(
                imageName: user.profileIconName,
                circleColor: circleColor,
                size: 40
            )
        )
        
        let hostingController = UIHostingController(rootView: circleAvatar)
        hostingController.view.backgroundColor = .clear
        hostingController.view.frame = self.bounds
        
        self.addSubview(hostingController.view)
        self.hostingController = hostingController
    }
    
    func updateUser(_ user: User) {
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupCircleAvatarView(user: user)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
    }
}
extension CLLocationCoordinate2D: Equatable {
    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        return lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }
}

#Preview {
    MapView()
        .environmentObject(UserManager())
}
