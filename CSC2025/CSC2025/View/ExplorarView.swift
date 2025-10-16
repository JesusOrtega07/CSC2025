//
//  ExplorarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//

import SwiftUI

struct ExplorarView: View {
    @EnvironmentObject var groupManager: GroupManager
    @EnvironmentObject var locationManager: LocationManager
    @Environment(\.dismiss) var dismiss
    var iniciarEnDestinoMapa: Bool = false
    var modoMapaInicial: MapMode = .both
    @State private var contenidoActual: RectanguloContenido
    @StateObject private var mapViewModel: MapViewModel
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    init(iniciarEnDestinoMapa: Bool = false, modoMapaInicial: MapMode = .both) {
        self.iniciarEnDestinoMapa = iniciarEnDestinoMapa
        self.modoMapaInicial = modoMapaInicial
        _contenidoActual = State(initialValue: iniciarEnDestinoMapa ? .destinoMapa : .grupoInicial)
        _mapViewModel = StateObject(wrappedValue: MapViewModel(initialMode: modoMapaInicial))
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                MapView(viewModel: mapViewModel)
                    .padding(.bottom, geo.size.height * 0.30)
                    .environmentObject(mapViewModel)
                
                RectangleMap(
                    geo: geo,
                    contenido: $contenidoActual,
                    selectedGroup: mapViewModel.selectedGroup,
                    mapViewModel: mapViewModel
                )
                .environmentObject(locationManager)
                
                CustomButton(action: {
                    dismiss()
                }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.04)
                .accessibilityLabel("Regresar")
                .accessibilityHint("Cierra el mapa y regresa a la pantalla anterior")
                .accessibilityAddTraits(.isButton)
            }
        }
        .onAppear {
            guard !hasAnnounced else { return }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isScreenFocused = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    let mensaje = iniciarEnDestinoMapa
                        ? "Pantalla de exploración con mapa. Visualiza destinos y grupos en el mapa interactivo"
                        : "Pantalla de exploración con mapa. Descubre grupos cercanos a tu ubicación"
                    UIAccessibility.post(
                        notification: .announcement,
                        argument: mensaje
                    )
                    hasAnnounced = true
                }
            }
        }
        .onAppear {
            if mapViewModel.mapMode == .stadiums {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    if let userLocation = locationManager.userLocation {
                        mapViewModel.calculateRouteToEstadioAzteca(from: userLocation)
                        contenidoActual = .destinoMapa
                    }
                }
            }
        }
    }
}

#Preview {
    ExplorarView()
        .environmentObject(GroupManager(userManager: UserManager()))
        .environmentObject(LocationManager())
}
