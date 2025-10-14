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
    @EnvironmentObject var groupManager: GroupManager
    @StateObject private var locationManager = LocationManager()
    @StateObject private var viewModel: MapViewModel
    
    init(initialMode: MapMode = .both) {
        _viewModel = StateObject(wrappedValue: MapViewModel(initialMode: initialMode))
    }
    
    var body: some View {
        ZStack {
            IntegratedMapView(
                coordinate: locationManager.userLocation ?? viewModel.defaultCoordinate,
                showUserLocation: locationManager.userLocation != nil,
                hasCenteredInitially: $viewModel.hasCenteredInitially,
                estadios: viewModel.estadios,
                groups: groupManager.groups,
                currentUserImageName: userManager.currentUser?.profileIconName ?? "user1",
                mapMode: viewModel.mapMode
            ).edgesIgnoringSafeArea(.all)
            
            VStack {
                HStack {
                    Spacer()
                    VStack(spacing: 10) {
                        MapModeButton(
                            title: "Grupos",
                            systemImage: "person.3.fill",
                            isSelected: viewModel.mapMode == .groups,
                            action: { viewModel.changeMapMode(.groups) }
                        )
                        
                        MapModeButton(
                            title: "Estadios",
                            systemImage: "soccerball",
                            isSelected: viewModel.mapMode == .stadiums,
                            action: { viewModel.changeMapMode(.stadiums) }
                        )
                        
                        MapModeButton(
                            title: "Ambos",
                            systemImage: "square.grid.2x2",
                            isSelected: viewModel.mapMode == .both,
                            action: { viewModel.changeMapMode(.both) }
                        )
                    }
                    .padding(.trailing, 10)
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    LocationButton {
                        if locationManager.userLocation != nil {
                            viewModel.resetCentering()
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                viewModel.resetCentering()
                            }
                        }
                    }
                    .padding(.trailing, 330)
                    .padding(.bottom, 150)
                }
            }
        }
        .onAppear {
            locationManager.requestLocationPermission()
        }
        .onChange(of: locationManager.userLocation) { oldLocation, newLocation in
            if newLocation != nil && !viewModel.hasCenteredInitially {
                viewModel.resetCentering()
            }
        }
    }
}

extension CLLocationCoordinate2D: @retroactive Equatable {
    public static func == (lhs: CLLocationCoordinate2D, rhs: CLLocationCoordinate2D) -> Bool {
        return lhs.latitude == rhs.latitude && lhs.longitude == rhs.longitude
    }
}

#Preview {
    MapView()
        .environmentObject(UserManager())
        .environmentObject(GroupManager(userManager: UserManager()))
}
