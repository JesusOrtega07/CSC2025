//
//  CustomButtonComponent.swift
//  CSC2025
//
//  Created by Jesus Ortega on 05/10/25.
//

import Foundation
import SwiftUI

enum ButtonStyle {
    case standard(fontColor: Color, backgroundColor: Color, buttonName: String, fontType: FontUtility, fontSize: CGFloat)
    case imageWithText(imageName: String, text: String, fontColor: Color, isSelected: Bool, fontType: FontUtility)
    case image(imageName: String)
    case viewStruct(() -> AnyView)
    case smallImage(imageName: String)
}

struct ButtonComponent: View {
    let action: () -> Void
    let style: ButtonStyle
    
    var body: some View {
        switch style {
        case .standard(let fontColor, let backgroundColor, let buttonName, let fontType, let fontSize):
            GeometryReader { geometry in
                Button {
                    action()
                } label: {
                    Text(buttonName)
                        .foregroundStyle(fontColor)
                        .font(.custom(fontType.name, size: fontSize)
                              )
                }
                .frame(maxWidth: .infinity)
                .frame(maxHeight: .infinity)
                .background(backgroundColor, in: .rect(cornerRadius: 20))
                .padding(.horizontal)
            }
            
        case .imageWithText(let imageName, let text, let fontColor, let isSelected, let fontType):
            Button(action: {
                action()
            }) {
                HStack {
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                    Text(text)
                        .font(.custom(fontType.name, size: 26))
                        .foregroundStyle(fontColor)
                        .underline(isSelected)
                }
                .cornerRadius(8)
            }
        case .image(imageName: let imageName):
            Button(action: {
                action()
            }) {
                HStack {
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                }
                .cornerRadius(8)
            }
        case .viewStruct(let viewBuilder):
            Button {
                action()
            } label: {
                AnyView{
                    viewBuilder()
                }
            }
        case .smallImage(let imageName):
            Button(action: {
                action()
            }) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
            }

        }
    }
}

#Preview{
    ButtonComponent(action: {}, style: .standard(fontColor: Color.white, backgroundColor: .black, buttonName: "Hola", fontType: .bold, fontSize: 20))
}
