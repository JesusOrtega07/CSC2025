//
//  FilterButton.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//

import SwiftUI

struct FilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.custom(FontUtility.medium.name, size: 12))
                .foregroundColor(isSelected ? .white : .black)
                .frame(width: 100, height: 28)
                .background(isSelected ? Color.moradoMexicano : Color.moradoMexicano.opacity(0.15))
                .cornerRadius(8)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

