//
//  BackgroundView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 04/10/25.
//
import SwiftUI

struct BackgroundView<Content: View>: View {
    let imageName: String
    let content: (GeometryProxy) -> Content
    
    init(imageName: String, @ViewBuilder content: @escaping (GeometryProxy) -> Content) {
        self.imageName = imageName
        self.content = content
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                content(geo) 
            }
        }
    }
}

