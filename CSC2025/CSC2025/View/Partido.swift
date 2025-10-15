//
//  Partido.swift
//  CSC2025
//
//  Created by Dan Figueroa on 11/10/25.
//

import SwiftUI

struct Partido: View {
    let partido: PartidoStruc
    @Environment(\.dismiss) var dismiss
    @StateObject private var partidosViewModel = PartidosViewModel()
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.2)
                    .ignoresSafeArea()
                    .accessibilityHidden(true)
                
                VStack(spacing: geo.size.height * -0.03) {
                    CustomRectangle(
                        estilo: .partidoDetalle(
                            equipoLocal: partido.equipoLocal,
                            equipoVisitante: partido.equipoVisitante,
                            etapa: partido.etapa,
                            hora: partido.hora,
                            fondo: Color.moradoMexicano,
                            tamaño: CGSize(
                                width: geo.size.width * 0.9,
                                height: geo.size.height * 0.3)
                        )
                    )
                    .padding(.top, geo.size.height * 0.05)
                    .accessibilityLabel("Partido: \(partido.equipoLocal) contra \(partido.equipoVisitante)")
                    .accessibilityValue("Etapa: \(partido.etapa), hora: \(partido.hora)")
                    .accessibilityAddTraits(.isHeader)
                    .accessibilityFocused($isScreenFocused)
                    
                    CustomRectangle(
                        estilo: .estadio(
                            tamaño: CGSize(
                                width: geo.size.width * 0.90,
                                height: geo.size.height * 0.26
                            ),action: {
                                partidosViewModel.showMapView = true
                            }
                        )
                    )
                    .accessibilityLabel("Información del estadio")
                    .accessibilityHint("Toca para ver la ubicación del estadio en el mapa")
                    .accessibilityAddTraits(.isButton)
                    
                    HStack(spacing: geo.size.height * 0.05) {
                        CustomButton(action: {
                            print("Peso presionado para \(partido.nombreCompleto)")
                        }, style: .imageWithText(imageName: "moneda", text: "Peso", fontColor: .white, isSelected: false, fontName: FontUtility.medium.name, fontSize: 24, width: 40, height: 40))
                        .accessibilityLabel("Peso")
                        .accessibilityHint("Ver información sobre precios y boletos del partido")
                        .accessibilityAddTraits(.isButton)
                        
                        CustomButton(action: {
                            print("Ruta presionado para \(partido.nombreCompleto)")
                        }, style: .imageWithText(imageName: "car", text: "Ruta", fontColor: .white, isSelected: false, fontName: FontUtility.medium.name, fontSize: 24, width: 40, height: 40))
                        .accessibilityLabel("Ruta")
                        .accessibilityHint("Ver rutas y cómo llegar al estadio")
                        .accessibilityAddTraits(.isButton)
                    }
                    .padding(.horizontal, geo.size.width * 0.04)
                    .padding(.vertical, geo.size.height * 0.02)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.moradoMexicano.opacity(0.7))
                            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                    )
                    .accessibilityElement(children: .contain)
                    .accessibilityLabel("Opciones del partido")
                }
                .frame(width: geo.size.width, height: geo.size.height)
                
                CustomButton(action: {
                    dismiss()
                }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.04)
                .accessibilityLabel("Regresar")
                .accessibilityHint("Regresa a la pantalla anterior")
                .accessibilityAddTraits(.isButton)
            }
        }
        .onAppear {
            guard !hasAnnounced else { return }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isScreenFocused = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    UIAccessibility.post(
                        notification: .announcement,
                        argument: "Detalles del partido entre \(partido.equipoLocal) y \(partido.equipoVisitante). \(partido.etapa) a las \(partido.hora)"
                    )
                    hasAnnounced = true
                }
            }
        }
        .fullScreenCover(isPresented: $partidosViewModel.showMapView) {
            ExplorarView(iniciarEnDestinoMapa: true)
        }
    }
}

#Preview {
    Partido(partido: PartidoStruc(
        equipoLocal: "Mexico",
        equipoVisitante: "España",
        etapa: "Fase de Grupos",
        hora: "15:00",
        fecha: "15 Nov 2025",
        estadio: "Estadio Azteca"
    ))
}
