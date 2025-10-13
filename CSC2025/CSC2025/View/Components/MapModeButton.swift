//
//  MapModeButton.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import SwiftUI

struct MapModeButton: View {
    let title: String
    let systemImage: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: systemImage)
                    .font(.system(size: 20))
                Text(title)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : .blue)
            .frame(width: 70, height: 60)
            .background(isSelected ? Color.blue : Color.white)
            .cornerRadius(12)
            .shadow(radius: 2)
        }
    }
}

struct LocationButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: "location.fill")
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(Color.blue)
                .clipShape(Circle())
                .shadow(radius: 4)
        }
    }
}
