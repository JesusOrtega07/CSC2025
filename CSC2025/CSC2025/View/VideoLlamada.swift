//
//  VideoLlamada.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//

import SwiftUI

struct VideoLlamada: View {
    let groupName: String
    @Environment(\.dismiss) var dismiss
    init(groupName: String = "Grupo") {
        self.groupName = groupName
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano
                    .ignoresSafeArea()
                Rectangle()
                    .overlay(
                        VStack(spacing:geo.size.height * 0.32) {
                            HStack(spacing:geo.size.height * 0.17) {
                                Text(groupName)
                                    .foregroundColor(.white)
                                    .font(.custom(FontUtility.bold.name, size: 20))
                                    .padding(.top,30)
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "altavoz", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                            }
                            
                            HStack(spacing:geo.size.height * 0.04){
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "videollamada", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                                
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "microfono1", width: geo.size.width * 0.09, height: geo.size.height * 0.05))
                                .background(Color.white)
                                .cornerRadius(20)
                                
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "traducir", width: geo.size.width * 0.095, height: geo.size.height * 0.05))
                                .background(Color.white)
                                .cornerRadius(20)
                                
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "colgar", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                            }.padding(.horizontal)
                            .glassEffect(in: .rect(cornerRadius: 50.0))
                            .glassEffect(.regular.tint(.moradoMexicano).interactive())
                        }
                    ).foregroundColor(.white.opacity(0.1))
                    .frame(width: geo.size.width * 0.92, height: geo.size.height * 0.55)
                    .cornerRadius(geo.size.width * 0.07)
                    .position(x: geo.size.width / 2, y: geo.size.height * 0.28)
                Rectangle()
                    .overlay(
                        CustomTextField(
                            placeholder: "Escribe tu mensaje aquí...",
                            text: .constant(""),
                            type: .textEditor,
                            backgroundColor: .moradoMexicano.opacity(0.2),
                            foregroundColor: .black,
                            tittleColor: .black,
                            cornerRadius: 12,
                            height: geo.size.height * 0.32,
                            width: geo.size.width * 0.9,
                            minHeight: geo.size.height * 0.32,
                            maxHeight: geo.size.height * 0.30
                        ).padding(.bottom,geo.size.height * 0.18)
                )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.60)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.84)
            }
            CustomButton(action: {
                dismiss()
            }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
            .position(x: geo.size.width * 0.12, y: geo.size.height * 0.01)
        }
    }
}

#Preview {
    VideoLlamada(groupName: "Huaceleros Tap")
}
