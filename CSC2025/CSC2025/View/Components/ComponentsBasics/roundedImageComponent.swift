//
//  roundedImageComponent.swift
//  CSC2025
//
//  Created by Dan Figueroa on 12/10/25.
//

import SwiftUI

struct roundedImageComponent: View {
    var imageName: String = ""
    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFill()
            .frame(width: 150, height: 150)
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke((imageName != "") ? Color.lila : Color.clear, lineWidth: 4)
            )
    }
}
#Preview {
    roundedImageComponent()
}
