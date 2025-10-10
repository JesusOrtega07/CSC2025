//
//  ExplorarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//
import SwiftUI

struct ExplorarView: View {
    var body: some View {
        GeometryReader { geo in
            ZStack {
                MapView()
                    .padding(.bottom, )
                    .padding(.bottom, geo.size.height * 0.30)
                
                Rectangle()
                    .overlay(content: {
                        VStack(spacing: geo.size.height * 0.027){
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
                            
                            HStack{
                                CustomButton(
                                    action: { print("ola") },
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
                                    action: { print("ola") },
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
                        }.padding(.bottom,geo.size.width * 0.46)
                    })
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.55)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.9)
                
                
                
                
            }
        }
    }
}

#Preview {
    ExplorarView()
}
