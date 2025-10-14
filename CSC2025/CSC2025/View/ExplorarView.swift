//
//  ExplorarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//

import SwiftUI

struct ExplorarView: View {
    @EnvironmentObject var groupManager: GroupManager
    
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
                MapView(initialMode: modoMapaInicial)
                    .padding(.bottom, geo.size.height * 0.30)
                
                RectangleMap(geo: geo, contenido: $contenidoActual)
            }
        }
    }
}

#Preview {
    ExplorarView()
        .environmentObject(GroupManager(userManager: UserManager()))
}
