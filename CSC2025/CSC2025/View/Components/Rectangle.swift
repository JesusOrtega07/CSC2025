//
//  Rectangle.swift
//  CSC2025
//
//  Created by Dan Figueroa on 08/10/25.
import SwiftUI

struct CustomRectangle: View {
    enum Style {
        case info(imagen: String, texto: String, fondo: Color, tamaño: CGSize, action: () -> Void)
    }
    
    var estilo: Style
    
    var body: some View {
        Button(action: {

            switch estilo {
            case let .info(_, _, _, _, action):
                action()
            }
        }) {
            switch estilo {
            case let .info(imagen, texto, fondo, tamaño, _):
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
}

#Preview {
    VStack {
        CustomRectangle(
            estilo: .info(
                imagen: "ZayuCamera",
                texto: "Apunta con la cámara y descubre el valor exacto en tu moneda.",
                fondo: Color.moradoMexicano,
                tamaño: CGSize(width: 300, height: 130),
                action: { print("Cámara presionada") }
            )
        )
        .padding()
        
        CustomRectangle(
            estilo: .info(
                imagen: "huddle talk",
                texto: "Conecta y chatea con personas alrededor del mundo.",
                fondo: Color.verdeMexicano,
                tamaño: CGSize(width: 300, height: 130),
                action: { print("Chat presionado") }
            )
        )
        .padding()
    }
}
