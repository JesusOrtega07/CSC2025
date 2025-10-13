//
//  ExplorarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//

import SwiftUI

struct ExplorarView: View {
    var iniciarEnDestinoMapa: Bool = false
    var modoMapaInicial: MapMode = .both
    @State private var contenidoActual: RectanguloContenido
    
    init(iniciarEnDestinoMapa: Bool = false, modoMapaInicial: MapMode = .both) {
        self.iniciarEnDestinoMapa = iniciarEnDestinoMapa
        self.modoMapaInicial = modoMapaInicial
        _contenidoActual = State(initialValue: iniciarEnDestinoMapa ? .destinoMapa : .grupoInicial)
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                MapView(initialMode: modoMapaInicial) // Pasar el modo inicial
                    .padding(.bottom, geo.size.height * 0.30)
                
                RectangleMap(geo: geo, contenido: $contenidoActual)
            }
        }
    }
}

#Preview {
    ExplorarView()
}
