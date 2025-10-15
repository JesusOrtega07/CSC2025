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
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.2)
                    .ignoresSafeArea()
                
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
                    
                    HStack(spacing: geo.size.height * 0.05) {
                        CustomButton(action: {
                            print("Peso presionado para \(partido.nombreCompleto)")
                        }, style: .imageWithText(imageName: "peso", text: "Peso", fontColor: .white, isSelected: false, fontName: FontUtility.medium.name, fontSize: 24, width: 40, height: 40))
                        
                        CustomButton(action: {
                            print("Ruta presionado para \(partido.nombreCompleto)")
                        }, style: .imageWithText(imageName: "car", text: "Ruta", fontColor: .white, isSelected: false, fontName: FontUtility.medium.name, fontSize: 24, width: 40, height: 40))
                    }
                    .padding(.horizontal, geo.size.width * 0.04)
                    .padding(.vertical, geo.size.height * 0.02)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.moradoMexicano.opacity(0.7))
                            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                    )
                }
                .frame(width: geo.size.width, height: geo.size.height)
                
                CustomButton(action: {
                    dismiss()
                }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.04)
            }
        }.fullScreenCover(isPresented: $partidosViewModel.showMapView) {
            ExplorarView(
                iniciarEnDestinoMapa: true,
                modoMapaInicial: .stadiums
            )
            .environmentObject(locationManager)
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
        estadio: "Estadio Azteca",
    ))
    .environmentObject(LocationManager())
}
