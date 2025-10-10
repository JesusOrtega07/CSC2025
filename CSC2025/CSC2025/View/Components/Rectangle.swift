//
//  Rectangle.swift
//  CSC2025
//
//  Created by Dan Figueroa on 08/10/25.

import SwiftUI

struct CustomRectangle: View {
    enum Style {
        case info(imagen: String, texto: String, fondo: Color, tamaño: CGSize, action: () -> Void)
        case partidos(partidos: [Partido], fondo: Color, tamaño: CGSize, onPartidoSelected: (Partido) -> Void)
        case grupo(imagenes: [String], nombreGrupo: String, creador: String, numMiembros: Int, fondo: Color, tamaño: CGSize) // Sin action
    }
    
    struct Partido: Identifiable {
        let id = UUID()
        let equipoLocal: String
        let equipoVisitante: String
        let action: () -> Void
    }
    
    var estilo: Style
    
    var body: some View {
        switch estilo {
        case .info:
            infoView
        case .partidos:
            partidosView
        case .grupo:
            grupoView
        }
    }
    
    private var infoView: some View {
        Button(action: {
            if case let .info(_, _, _, _, action) = estilo {
                action()
            }
        }) {
            if case let .info(imagen, texto, fondo, tamaño, _) = estilo {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(fondo)
                        .frame(width: tamaño.width, height: tamaño.height)
                        .shadow(color: .black, radius: 5, x: 0, y: 2)

                    HStack(spacing: -35) {
                        Image(imagen)
                            .resizable()
                            .scaledToFit()
                            .frame(width: tamaño.width * 0.40, height: tamaño.width * 0.50)
                            .padding(.bottom, 20)
                        
                        Text(texto)
                            .font(.custom("Poppins-SemiBold", size: tamaño.width * 0.045))
                            .foregroundColor(.white)
                            .lineLimit(10)
                            .padding(.leading, tamaño.width * 0.12)
                            .padding(.trailing)
                        
                        Spacer()
                    }
                    .frame(width: tamaño.width, height: tamaño.height)
                }
                .frame(width: tamaño.width, height: tamaño.height)
            }
        }
    }
    
    private var partidosView: some View {
        Group {
            if case let .partidos(partidos, fondo, tamaño, _) = estilo {
                ZStack {
                   
                    RoundedRectangle(cornerRadius: 20)
                        .fill(fondo)
                        .frame(width: tamaño.width, height: tamaño.height)
                        .shadow(color: .black, radius: 5, x: 0, y: 2)
                   
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 30) {
                            ForEach(partidos) { partido in
                                Button(action: partido.action) {
                                    HStack(spacing: 20) {
                                       
                                        Image(partido.equipoLocal)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 50, height: 50)
                    
                                        Text("VS")
                                            .font(.custom("Poppins-SemiBold", size: 12))
                                            .foregroundColor(.white)
                                        Image(partido.equipoVisitante)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 50, height: 50)
                                    }
                                    .padding(15)
                                    .glassEffect(.regular.tint(.moradoMexicano.opacity(0.4)).interactive())
                                    
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .frame(width: tamaño.width, height: tamaño.height)
                }
            }
        }
    }
    
    private var grupoView: some View {
        Group {
            if case let .grupo(imagenes, nombreGrupo, creador, numMiembros, fondo, tamaño) = estilo {
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(fondo)
                        .frame(width: tamaño.width, height: tamaño.height)
                        .shadow(color: .black, radius: 5, x: 0, y: 2)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: -15) {
                            ForEach(Array(imagenes.prefix(4).enumerated()), id: \.offset) { index, imagen in
                                Image(imagen)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 40, height: 40)
                                    .glassEffect()
                            }
                        }
                        Text(nombreGrupo)
                            .font(.custom("Poppins-Bold", size: 20))
                            .foregroundColor(.white)
                            .lineLimit(1)

                        HStack {
                            Text("Creado por: \(creador)")
                                .font(.custom(FontUtility.regular.name, size: 14))
                                .foregroundColor(.white.opacity(0.9))
                            
                            Spacer()
                            
                            HStack(spacing: 6) {
                                Text("#Funny")
                                    .font(.custom(FontUtility.regular.name, size: 12))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.white.opacity(0.3))
                                    .cornerRadius(8)
                                
                                Text("#Amables")
                                    .font(.custom(FontUtility.regular.name, size: 12))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.white.opacity(0.3))
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 15)
                }
                .frame(width: tamaño.width, height: tamaño.height)
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        CustomRectangle(
            estilo: .grupo(
                imagenes: ["memoji3", "memoji4", "memoji6", "memoji7"],
                nombreGrupo: "Futbolitos33",
                creador: "Ana Solis",
                numMiembros: 10,
                fondo: Color.moradoMexicano,
                tamaño: CGSize(width: 370, height: 150)
            )
        )
        .padding(.horizontal)
    }
}
