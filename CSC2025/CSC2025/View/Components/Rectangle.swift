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
        case grupo(imagenes: [String], nombreGrupo: String, creador: String, numMiembros: Int, fondo: Color, tamaño: CGSize)
        case partidoDetalle(equipoLocal: String,equipoVisitante: String,
                            etapa: String,hora: String,fondo: Color,
                            tamaño: CGSize)
       case estadio(tamaño: CGSize, action: () -> Void)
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
        case .partidoDetalle:
            partidoDetalleView
        case .estadio:
            estadioView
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
            if case let .grupo(imagenes, nombreGrupo, creador, _, fondo, tamaño) = estilo {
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
    
    private var partidoDetalleView: some View {
        Group{
            if case let .partidoDetalle(equipoLocal, equipoVisitante, etapa, hora, fondo, tamaño) = estilo {
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(fondo)
                        .frame(width: tamaño.width, height: tamaño.height)
                        .shadow(color: .black, radius: 5, x: 0, y: 2)
                    
                    VStack(spacing: 30) {
                        Text(etapa)
                            .font(.custom("Poppins-SemiBold", size: 24))
                            .foregroundColor(.white)
                        
                        
                        HStack(spacing: 50) {
                            VStack(spacing: 8) {
                                Image(equipoLocal)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 70, height: 70)
                                
                                Text(equipoLocal)
                                    .font(.custom("Poppins-SemiBold", size: 14))
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                            }
                            
                            Text("VS")
                                .font(.custom("Poppins-Bold", size: 18))
                                .foregroundColor(.white)
                            
                            VStack(spacing: 8) {
                                Image(equipoVisitante)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 70, height: 70)
                                
                                Text(equipoVisitante)
                                    .font(.custom("Poppins-SemiBold", size: 14))
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                            }
                        }
                        Text(hora)
                            .font(.custom("Poppins-Medium", size: 24))
                            .foregroundColor(.white)
                        
                    }
                    .padding(20)
                }
                .frame(width: tamaño.width, height: tamaño.height)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var estadioView: some View {
        Group{
            if case let .estadio(tamaño,action) = estilo {
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.verdeMexicano)
                        .frame(width: tamaño.width, height: tamaño.height)
                        .shadow(color: .black, radius: 5, x: 0, y: 2)
                    
                    VStack(spacing: 20) {
                        
                        HStack(spacing: 10) {
                            Image("estadio ")
                                .resizable()
                                .frame(width: 50, height: 50)
                            Text("Estadio Azteca")
                                .font(.custom("Poppins-Bold", size: 18))
                                .foregroundColor(.white)
                            
                            
                        }.padding(.trailing,100)
                            .padding(.bottom,20)
                        
                        HStack{
                            CustomButton(action: {
                                action()
                            }, style: .imageWithText(imageName: "marcador", text: "Ver en el mapa", fontColor: .moradoMexicano, isSelected: false, fontName: FontUtility.medium.name, fontSize: 23, width: 30, height:50))
                            .background(Color.white)
                            .cornerRadius(12)
                            .padding(.trailing,80)
                            
                        }
            
                    }
                    Logo(style: .horizontal(imageName: "mascotaMex", title: "", imageWidth: 200, imageHeight: 280, fontSize: 12, spacing: 0, titleColor: . verdeMexicano, shadowEnabled: true, animationEnabled: true))
                        .padding(.leading,  250)
                        .padding(.top,  50)
                    
                }
                .padding(20)
            }
        }
    }
        
}

#Preview {
    /*VStack(spacing: 20) {
        CustomRectangle(
            estilo: .estadio(tamaño: CGSize(width: 350, height: 200),)
        )
    }*/
}
