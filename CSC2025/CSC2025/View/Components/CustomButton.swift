//
//  CustomButton.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

enum CustomButtonStyle {
    case standard(fontColor: Color, backgroundColor: Color, buttonName: String, fontName: String, fontSize: CGFloat, width: CGFloat, height: CGFloat)
    case imageWithText(imageName: String, text: String, fontColor: Color, isSelected: Bool, fontName: String, fontSize: CGFloat, width: CGFloat, height: CGFloat)
    case image(imageName: String, width: CGFloat, height: CGFloat)
    case viewStruct(view: AnyView, width: CGFloat, height: CGFloat)
    case smallImage(imageName: String, width: CGFloat, height: CGFloat)
    case textOnly(text: String, fontColor: Color, fontName: String, fontSize: CGFloat) // 👈 nuevo
}

struct CustomButton: View {
    let action: () -> Void
    let style: CustomButtonStyle
    
    var body: some View {
        switch style {
            
        case .standard(let fontColor, let backgroundColor, let buttonName, let fontName, let fontSize, let width, let height):
            Button(action: action) {
                Text(buttonName)
                    .font(.custom(fontName, size: fontSize))
                    .foregroundStyle(fontColor)
                    .frame(maxWidth: .infinity)
            }
            .frame(width: width, height: height)
            .background(backgroundColor, in: .rect(cornerRadius: 20))
            .padding(.horizontal)
            
        case .imageWithText(let imageName, let text, let fontColor, let isSelected, let fontName, let fontSize, let width, let height):
            Button(action: action) {
                HStack {
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: width, height: height)
                    Text(text)
                        .font(.custom(fontName, size: fontSize))
                        .foregroundStyle(fontColor)
                        .underline(isSelected)
                }
                .cornerRadius(8)
            }
            
        case .image(let imageName, let width, let height):
            Button(action: action) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: width, height: height)
                    .cornerRadius(8)
            }
            
        case .viewStruct(let view, let width, let height):
            Button(action: action) {
                view
            }
            .frame(width: width, height: height)
            
        case .smallImage(let imageName, let width, let height):
            Button(action: action) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: width, height: height)
            }
            
        case .textOnly(let text, let fontColor, let fontName, let fontSize):
            Button(action: action) {
                Text(text)
                    .font(.custom(fontName, size: fontSize))
                    .foregroundStyle(fontColor)
            }
        }
    }
}
#Preview {
    VStack(spacing: 20) {
        CustomButton(
            action: { print("login") },
            style: .standard(
                fontColor: .white,
                backgroundColor: .green,
                buttonName: "Login",
                fontName: "Helvetica Neue",
                fontSize: 18,
                width:200,
                height: 20
            )
        )
    }
}
