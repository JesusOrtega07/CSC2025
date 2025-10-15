//
//  ExplorarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//

import SwiftUI

struct ExplorarView: View {
    @EnvironmentObject var groupManager: GroupManager
    @Environment(\.dismiss) var dismiss
    var iniciarEnDestinoMapa: Bool = false
    var modoMapaInicial: MapMode = .both
    @State private var contenidoActual: RectanguloContenido
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    init(iniciarEnDestinoMapa: Bool = false, modoMapaInicial: MapMode = .both) {
        self.iniciarEnDestinoMapa = iniciarEnDestinoMapa
        self.modoMapaInicial = modoMapaInicial
        _contenidoActual = State(initialValue: iniciarEnDestinoMapa ? .destinoMapa : .grupoInicial)
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                MapView(initialMode: modoMapaInicial)
                    .padding(.bottom, geo.size.height * 0.30)
                    .accessibilityLabel("Mapa de grupos y ubicaciones")
                    .accessibilityHint("Muestra la ubicación de grupos cercanos en el mapa")
                    .accessibilityAddTraits(.isImage)
                    .accessibilityFocused($isScreenFocused)
                
                RectangleMap(geo: geo, contenido: $contenidoActual)
                    .accessibilityLabel("Panel de información de grupos")
                    .accessibilityHint("Muestra detalles de los grupos seleccionados")
                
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
    }
}

#Preview {
    ExplorarView()
        .environmentObject(GroupManager(userManager: UserManager()))
}
