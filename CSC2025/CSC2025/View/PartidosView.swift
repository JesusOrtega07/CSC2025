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
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.2)
                    .ignoresSafeArea()
                
                VStack {
                    Text("Todos los Partidos")
                        .font(.custom("Poppins-Bold", size: 28))
                        .foregroundColor(.verdeMexicano)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    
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
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                    .frame(width: geo.size.width - 62,
                           height: geo.size.height * 0.83)
                }.padding(.bottom,50)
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
