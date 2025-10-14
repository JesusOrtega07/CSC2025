//
//  SearchBarComponent.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//

import SwiftUI

enum SearchBarStyle {
    case standard 
    case withSend
}

struct SearchBarComponent: View {
    @State private var searchText: String = ""
    var compactMode: Bool = false
    var style: SearchBarStyle = .standard
    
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
        Group {
            switch style {
            case .standard:
                standardSearchBar
            case .withSend:
                withSendSearchBar
            }
        }
    }
    
    private var standardSearchBar: some View {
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
                    print("Activando micrófono")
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
    
    private var withSendSearchBar: some View {
        HStack(spacing: 12) {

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
                
                // TextField
                TextField("Enviar", text: $searchText)
                    .padding(.vertical, textFieldPadding)
                    .padding(.horizontal, textFieldPadding)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundColor(Color.black)
                    .clipShape(RoundedRectangle(cornerRadius: compactMode ? 15 : 20))
                    .autocorrectionDisabled(true)
                    .font(.system(size: compactMode ? 14 : 16))
                
                ZStack {
                    Button(action: {
                        print("Enviando mensaje: \(searchText)")
                    }) {
                        Image(systemName: "paperplane.fill")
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
            .shadow(color: .gray, radius: compactMode ? 3 : 5, y: compactMode ? 2 : 3)
            .frame(height: barHeight)

            Button(action: {
                print("Activando micrófono")
            }) {
                Image(systemName: "microphone.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: iconSize, height: iconSize)
                    .foregroundColor(.black)
                    .padding(buttonPadding)
                    .background(Color.moradoMexicano.opacity(0.35))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    VStack(spacing: 20) {
       
        SearchBarComponent(style: .withSend)
    
        Spacer()
    }
    .padding()
}
