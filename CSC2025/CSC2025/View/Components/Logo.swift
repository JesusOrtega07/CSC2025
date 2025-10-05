//
//  Loga.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//

import SwiftUI

struct Logo: View {
    let imageName: String
    let title: String
    let imageWidth: CGFloat
    let imageHeight: CGFloat
    let fontSize: CGFloat
    let spacing: CGFloat
    let titleColor: Color
    let shadowEnabled: Bool
    let animationEnabled: Bool
    
    @State private var animate = false
    
    var body: some View {
        HStack(spacing: spacing) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: imageWidth, height: imageHeight)
                .shadow(
                    color: shadowEnabled ? .black.opacity(0.2) : .clear,
                    radius: shadowEnabled ? imageWidth * 0.03 : 0,
                    x: shadowEnabled ? -imageWidth * 0.04 : 0,
                    y: shadowEnabled ? imageHeight * 0.03 : 0
                )
                .scaleEffect(animationEnabled && animate ? 1.05 : 1.0)
                .onAppear {
                    if animationEnabled {
                        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                            animate.toggle()
                        }
                    }
                }
            
            Text(title)
                .font(.custom("Rammetto One", size: fontSize))
                .foregroundColor(titleColor)
                .bold()
        }
    }
}

#Preview {
    ZStack {
        Color.green.ignoresSafeArea()
        Logo(
            imageName: "mascotaMex",
            title: "MatchÜp",
            imageWidth: 150,
            imageHeight: 120,
            fontSize: 40,
            spacing: -50,
            titleColor: .white,
            shadowEnabled: true,
            animationEnabled: true
        )
    }
}
