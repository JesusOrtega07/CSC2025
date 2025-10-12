//
//  Logo.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//

import SwiftUI

enum LogoStyle {
    case horizontal(
        imageName: String,title: String,imageWidth: CGFloat,
        imageHeight: CGFloat,fontSize: CGFloat,spacing: CGFloat,
        titleColor: Color,shadowEnabled: Bool,animationEnabled: Bool
    )
    
    case vertical(
        imageName: String,title: String,imageWidth: CGFloat,
        imageHeight: CGFloat,fontSize: CGFloat,spacing: CGFloat,
        titleColor: Color,shadowEnabled: Bool,animationEnabled: Bool,alignment: HorizontalAlignment
    )
}

struct Logo: View {
    let style: LogoStyle
    
    @State private var animate = false
    
    var body: some View {
        switch style {
            
        case .horizontal(let imageName, let title, let imageWidth, let imageHeight, let fontSize, let spacing, let titleColor, let shadowEnabled, let animationEnabled):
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
                    .font(.custom(FontUtility.rammetto.name, size: fontSize))
                    .foregroundColor(titleColor)
                    .bold()
            }
            
        case .vertical(let imageName, let title, let imageWidth, let imageHeight, let fontSize, let spacing, let titleColor, let shadowEnabled, let animationEnabled, let alignment):
            VStack(alignment: alignment, spacing: spacing) {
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
                    .font(.custom(FontUtility.rammetto.name, size: fontSize))
                    .foregroundColor(titleColor)
                    .bold()
                    .multilineTextAlignment(alignment == .leading ? .leading :
                                           alignment == .trailing ? .trailing : .center)
            }
        }
    }
}

#Preview {

            Logo(
                style: .horizontal(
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
            )
            
}
