//
//  Eslogan.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//
import SwiftUI

struct Eslogan: View {
    let imageNames: [String]
    let size: CGFloat
    let duration: Double

    @State private var currentIndex = 0
    @State private var opacity: Double = 1.0

    var body: some View {
        Image(imageNames[currentIndex])
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .opacity(opacity)
            .onAppear {
                startAnimation()
            }
            
    }

    private func startAnimation() {
        Timer.scheduledTimer(withTimeInterval: duration, repeats: true) { _ in
            withAnimation(.easeInOut(duration: duration / 2)) {
                opacity = 0
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + duration / 2) {
                currentIndex = (currentIndex + 1) % imageNames.count
                withAnimation(.easeInOut(duration: duration / 2)) {
                    opacity = 1
                }
            }
        }
    }
}

#Preview {
    Eslogan(
        imageNames: ["nous26","somos26", "we are"],
        size: 400,
        duration: 1.5
    )
}
