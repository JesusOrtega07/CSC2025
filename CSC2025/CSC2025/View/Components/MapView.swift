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
    @ObservedObject var viewModel: MapViewModel
    
    init(viewModel: MapViewModel) {
        self._viewModel = ObservedObject(wrappedValue: viewModel)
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
                mapMode: viewModel.mapMode,
                onGroupSelected: { selectedGroup in
                    DispatchQueue.main.async {
                        print("📍 MapView - Recibiendo grupo: \(selectedGroup?.name ?? "nil")")
                        viewModel.selectGroup(selectedGroup)
                    }
                },
                selectedGroup: $viewModel.selectedGroup,
                route: $viewModel.route
            ).edgesIgnoringSafeArea(.all)
            
            VStack {
                HStack {
                    Spacer()
                    VStack(spacing: 10) {
                        MapModeButton(
                            title: "Grupos",
                            systemImage: "person.3.fill",
                            isSelected: viewModel.mapMode == .groups,
                            action: {
                                DispatchQueue.main.async {
                                    viewModel.changeMapMode(.groups)
                                }
                            }
                        )
                        
                        MapModeButton(
                            title: "Estadios",
                            systemImage: "soccerball",
                            isSelected: viewModel.mapMode == .stadiums,
                            action: {
                                DispatchQueue.main.async {
                                    viewModel.changeMapMode(.stadiums)
                                }
                            }
                        )
                        
                        MapModeButton(
                            title: "Ambos",
                            systemImage: "square.grid.2x2",
                            isSelected: viewModel.mapMode == .both,
                            action: {
                                DispatchQueue.main.async {
                                    viewModel.changeMapMode(.both)
                                }
                            }
                        )
                    }
                    .padding(.trailing, 10)
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    LocationButton {
                        if locationManager.userLocation != nil {
                            DispatchQueue.main.async {
                                viewModel.resetCentering()
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                    viewModel.resetCentering()
                                }
                            }
                        }
                    }
                    .padding(.trailing, 330)
                    .padding(.bottom, 150)
                }
            }
            
            if viewModel.isCalculatingRoute {
                ProgressView("Calculando ruta...")
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 5)
            }
        }
        .onAppear {
            locationManager.requestLocationPermission()
        }
        .onChange(of: locationManager.userLocation) { oldLocation, newLocation in
            if newLocation != nil && !viewModel.hasCenteredInitially {
                DispatchQueue.main.async {
                    viewModel.resetCentering()
                }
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
    MapView(viewModel: MapViewModel())
        .environmentObject(UserManager())
        .environmentObject(GroupManager(userManager: UserManager()))
}
