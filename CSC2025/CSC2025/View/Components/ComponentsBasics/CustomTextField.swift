//
//  TextField.swift
//  CSC2025
//
//  Created by Dan Figueroa on 02/10/25.
//
import SwiftUI

struct CustomTextField: View {
    enum FieldType {
        case normal
        case secure
        case textEditor
    }
    
    let placeholder: String
    @Binding var text: String
    let type: FieldType
    var backgroundColor: Color
    var foregroundColor: Color
    var tittleColor: Color
    var cornerRadius: CGFloat
    var height: CGFloat
    var width: CGFloat
    
    
    @FocusState private var isFocused: Bool
    @State private var isPasswordVisible: Bool = false
    
    var body: some View {
        VStack(alignment: .leading) {
            Group {
                switch type {
                case .normal:
                    TextField(placeholder, text: $text)
                    
                case .secure:
                    HStack {
                        if isPasswordVisible {
                            TextField(placeholder, text: $text)
                        } else {
                            SecureField(placeholder, text: $text)
                        }
                        
                        Button(action: {
                            isPasswordVisible.toggle()
                        }) {
                            Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                .foregroundColor(.gray)
                        }
                    }
                    
                case .textEditor:
                    ZStack(alignment: .topLeading) {
                        TextEditor(text: $text)
                            .focused($isFocused)
                            .scrollContentBackground(.hidden)
                            .frame(minHeight: height)
                        
                        if text.isEmpty && !isFocused {
                            Text(placeholder)
                                .foregroundColor(foregroundColor.opacity(0.5))
                                .padding(.top, 8)
                                .padding(.leading, 4)
                        }
                    }
                }
            }
            .textFieldStyle(.plain)
            .padding()
            .frame(width: width, height: height)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .font(.headline)
            .foregroundColor(foregroundColor)
            .onAppear {
                UITextView.appearance().backgroundColor = .clear
            }
        }
    }
}

#Preview {
    VStack {
        CustomTextField(
            placeholder: "Correo",
            text: .constant(""),
            type: .normal,
            backgroundColor: .white,
            foregroundColor: .black,
            tittleColor: .black,
            cornerRadius: 10,
            height: 45,
            width: 250
        )
        
        CustomTextField(
            placeholder: "Contraseña",
            text: .constant(""),
            type: .secure,
            backgroundColor: .white,
            foregroundColor: .black,
            tittleColor: .black,
            cornerRadius: 10,
            height: 40,
            width: 20
        )
    }
    .padding(.horizontal)
    .shadow(color: .gray, radius:1 , x: 0, y: 3)
}
