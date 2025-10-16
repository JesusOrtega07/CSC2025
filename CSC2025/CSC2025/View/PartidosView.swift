//
//  PartidosView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 11/10/25.
//

import SwiftUI

struct PartidosView: View {
    @StateObject private var viewModel = PartidosViewModel()
    @Environment(\.dismiss) var dismiss
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.2)
                    .ignoresSafeArea()
                    .accessibilityHidden(true)
                
                VStack {
                    Text("Todos los Partidos")
                        .font(.custom("Poppins-Bold", size: 28))
                        .foregroundColor(.verdeMexicano)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                        .accessibilityAddTraits(.isHeader)
                        .accessibilityLabel("Todos los Partidos")
                        .accessibilityFocused($isScreenFocused)
                    
                    ScrollView {
                        VStack(spacing: 16) {
                            LazyVStack(spacing: 25) {
                                ForEach(viewModel.partidos) { partido in
                                    CustomRectangle(
                                        estilo: .partidoCard(
                                            partido: partido,
                                            fondo: .moradoMexicano,
                                            tamaño: CGSize(
                                                width: geo.size.width - 62,
                                                height: geo.size.height * 0.20
                                            ),
                                            onVerMas: {
                                                viewModel.seleccionarPartido(partido)
                                            }
                                        )
                                    )
                                    .padding(.horizontal)
                                    .accessibilityLabel("Partido: \(partido.equipoLocal) contra \(partido.equipoVisitante)")
                                    .accessibilityHint("Toca para ver detalles del partido")
                                    .accessibilityAddTraits(.isButton)
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                    .frame(width: geo.size.width - 62,
                           height: geo.size.height * 0.83)
                    .accessibilityLabel("Lista de partidos disponibles")
                    .accessibilityHint("Desliza verticalmente para ver todos los partidos")
                }.padding(.bottom,50)
            }
        }
        .onAppear {
            guard !hasAnnounced else { return }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isScreenFocused = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    UIAccessibility.post(
                        notification: .announcement,
                        argument: "Pantalla de partidos. Explora todos los partidos disponibles y selecciona uno para ver más detalles"
                    )
                    hasAnnounced = true
                }
            }
        }
        .fullScreenCover(isPresented: $viewModel.mostrarPartidoDetalle) {
            if let partido = viewModel.partidoSeleccionado {
                Partido(partido: partido)
            }
        }
    }
}

#Preview {
    PartidosView()
}
