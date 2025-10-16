//
//  BotonPerfil.swift
//  CSC2025
//
//  Created by Dan Figueroa on 15/10/25.
//

import SwiftUI

struct BotonPerfil: View {
    let image: String
    let text: String
    
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(Color.gray.opacity(0.15))
            .overlay(
                    HStack(spacing: 12) {
                        Image(systemName: image)
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.moradoMexicano)
                            .frame(width: 30, height: 30)
                        
                        Text(text)
                            .font(.custom(FontUtility.medium.name, size: 16))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.leading)
                            .lineLimit(2)
 
                        Spacer()
                        
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.gray)
                    }
    
            )
            .frame(width: 350,height: 70)
    }
}

#Preview {
    BotonPerfil(image: "gearshape", text: "Configuacion")
}
