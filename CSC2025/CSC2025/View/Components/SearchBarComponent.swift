//
//  SearchBarComponent.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//

import SwiftUI

struct SearchBarComponent: View {
    @State private var searchText: String = ""
    var compactMode: Bool = false
    
    private var textFieldPadding: CGFloat {
        compactMode ? 10 : 10
    }
    
    private var iconSize: CGFloat {
        compactMode ? 20 : 20
    }
    
    private var buttonPadding: CGFloat {
        compactMode ? 0 : 3
    }
    
    private var barHeight: CGFloat {
        compactMode ? 10 : 10
    }
    
    var body: some View {
        HStack(spacing: -3) {
            
            ZStack {
                Button(action: {
                    print("Buscando: \(searchText)")
                }) {
                    Image(systemName: "magnifyingglass")
                        .resizable()
                        .scaledToFit()
                        .frame(width: iconSize, height: iconSize)
                        .foregroundColor(.black)
                        .padding(buttonPadding)
                }
                
            }
            
            TextField("Buscar...", text: $searchText)
                .padding(.vertical, textFieldPadding)
                .padding(.horizontal, textFieldPadding)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundColor(Color.black)
                .clipShape(RoundedRectangle(cornerRadius: compactMode ? 15 : 20))
                .autocorrectionDisabled(true)
                .font(.system(size: compactMode ? 14 : 16))
            
            ZStack {
                Button(action: {
                    print("Buscando: \(searchText)")
                }) {
                    Image(systemName: "microphone.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: iconSize, height: iconSize)
                        .foregroundColor(.black)
                        .padding(buttonPadding)
                }
                
            }
            
        }
        .padding(.horizontal, compactMode ? 8 : 10)
        .background(Color.moradoMexicano.opacity(0.35))
        .cornerRadius(compactMode ? 30 : 50)
        .padding(.horizontal)
        .shadow(color: .gray, radius: compactMode ? 3 : 5, y: compactMode ? 2 : 3)
        .frame(height: barHeight)
    }
}

#Preview {
    SearchBarComponent()
}
