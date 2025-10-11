//
//  ExplorarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.

import SwiftUI

struct ExplorarView: View {
    @State private var contenidoActual: RectanguloContenido = .grupoInicial
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                MapView()
                    .padding(.bottom, geo.size.height * 0.30)
                
                RectangleMap(geo: geo, contenido: $contenidoActual)
            }
        }
    }
}

#Preview {
    ExplorarView()
}
