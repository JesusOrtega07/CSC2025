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
    @Published var selectedImage: String = "user1"
    @Published var showImagePicker: Bool = false 
    
    
    let availableImages = ["user1", "user2", "user3", "user4", "user5", "user6","user7","user8","user9","user10","user11","user12","user13","user14","user15"]
    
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
