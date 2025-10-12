//
//  RegisterViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//

import SwiftUI
internal import Combine

class RegisterViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var hasDisability: Bool = false
    @Published var acceptedTerms: Bool = false
    @Published var showConfiguration: Bool = false
    @Published var isLoggedIn: Bool = false
    @Published var selectedImage: String = "user1" // Nueva propiedad para la imagen
    @Published var showImagePicker: Bool = false // Para mostrar el picker
    
    func register() {
        print("""
        Registro:
        Nombre: \(name)
        Email: \(email)
        Password: \(password)
        Tiene discapacidad: \(hasDisability)
        Aceptó términos: \(acceptedTerms)
        """)
        
        if hasDisability {
            showConfiguration = true
        }
    }
    
    func login() {
        print("Login con email: \(email), password: \(password)")
        withAnimation(.easeInOut) {
            isLoggedIn = true
        }
    }
}
