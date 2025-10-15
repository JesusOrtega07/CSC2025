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
