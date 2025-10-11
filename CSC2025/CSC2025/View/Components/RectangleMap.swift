//
//  RectangleMap.swift
//  CSC2025
// Ubicación obtenida: 14.89465690924782, -92.27133893940712
// Ubicación obtenida: 14.89465690924782, -92.27133893940712
//  Created by Dan Figueroa on 10/10/25.
//
import SwiftUI

enum RectanguloContenido {
    case grupoInicial
    case destinoMapa
}

struct RectangleMap: View {
    let geo: GeometryProxy
    @Binding var contenido: RectanguloContenido
    
    var body: some View {
        VStack(spacing: geo.size.height * 0.027) {
            switch contenido {
            case .grupoInicial:

                CustomRectangle(
                    estilo: .grupo(
                        imagenes: ["memoji3", "memoji4", "memoji6", "memoji7"],
                        nombreGrupo: "Futbolitos33",
                        creador: "Ana Solis",
                        numMiembros: 10,
                        fondo: Color.moradoMexicano,
                        tamaño: CGSize(width: geo.size.width * 0.9, height: 150)
                    )
                )
                .padding(.horizontal)
                
                HStack(spacing: 15) {
                    CustomButton(
                        action: { print("UNIRSE") },
                        style: .standard(
                            fontColor: .white,
                            backgroundColor: .moradoMexicano,
                            buttonName: "UNIRSE",
                            fontName: FontUtility.bold.name,
                            fontSize: 18,
                            width: 140,
                            height: 45
                        )
                    )
                    
                    CustomButton(
                        action: { contenido = .destinoMapa },
                        style: .standard(
                            fontColor: .white,
                            backgroundColor: .verdeMexicano,
                            buttonName: "COMO LLEGAR",
                            fontName: FontUtility.bold.name,
                            fontSize: 18,
                            width: 140,
                            height: 45
                        )
                    )
                }
                
            case .destinoMapa:
                
                Text("Cómo llegar")
                    .font(. custom(FontUtility.medium.name, size: 20))
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .padding(.trailing,210)
                
                HStack(spacing: 40) {
                    CustomButton(
                        action: { print("Compartir ubicación") },
                        style: .image(
                            imageName: "car",
                            width: geo.size.width * 0.08,
                            height: geo.size.height * 0.04)
                    ).frame(width: geo.size.width * 0.2, height: geo.size.height * 0.055)
                        .background(Color.verdeMexicano.opacity(0.7))
                        .cornerRadius(12)
                    
                    CustomButton(
                        action: { print("Guardar destino") },
                        style: .image(
                            imageName: "metro",
                            width: geo.size.width * 0.08,
                            height: geo.size.height * 0.04)
                    ).frame(width: geo.size.width * 0.2, height: geo.size.height * 0.055)
                        .background(Color.verdeMexicano.opacity(0.7))
                        .cornerRadius(12)
                    
                    CustomButton(
                        action: { print("Más opciones") },
                        style: .image(
                            imageName: "walking",
                            width: geo.size.width * 0.08,
                            height: geo.size.height * 0.04)
                    ).frame(width: geo.size.width * 0.2, height: geo.size.height * 0.055)
                        .background(Color.verdeMexicano.opacity(0.7))
                        .cornerRadius(12)
                }
                
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top, spacing: 30) {
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            Text("Distancia")
                                .font(. custom(FontUtility.medium.name, size: 12))
                                .foregroundColor(.gray)
                            
                            Text("0.5 km")
                                .font(. custom(FontUtility.medium.name, size: 20))
                                .foregroundColor(.black)
                            
                        }
                        .frame(width: 80)
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Dirección")
                                .font(. custom(FontUtility.medium.name, size: 12))
                                .foregroundColor(.gray)
                            
                            Text("Av. Zares, Col. Carlos V,\nmz 45, lote #20 30720")
                                .font(. custom(FontUtility.medium.name, size: 15))
                                .foregroundColor(.black)
                                .multilineTextAlignment(.trailing)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
                .frame(width: geo.size.width * 0.9)
                .background(Color.verdeMexicano.opacity(0.2))
                .cornerRadius(16)
                .shadow(color: .gray.opacity(0.2), radius: 8, x: 0, y: 2)
            }
        }
        .padding(.bottom, geo.size.width * 0.46)
        .frame(width: geo.size.width * 1, height: geo.size.height * 0.55)
        .background(Color.white)
        .cornerRadius(geo.size.width * 0.09)
        .position(x: geo.size.width * 0.5, y: geo.size.height * 0.9)
        .shadow(radius: 5)
    }
}

#Preview {
    @Previewable @State var contenido: RectanguloContenido = .destinoMapa
    GeometryReader { geo in
        RectangleMap(geo: geo, contenido: $contenido)
    }
}
