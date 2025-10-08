//
//  RegisterViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import Foundation
internal import Combine

class RegisterViewModel: ObservableObject {
    @Published var name = ""
    @Published var email = ""
    @Published var password = ""
    @Published var hasDisability = false
    @Published var acceptedTerms = false
    @Published var showConfiguration = false
    
    func register() {
        guard !name.isEmpty, !email.isEmpty, !password.isEmpty else {
            print("Campos vacíos")
            return
        }
        print("Registro con email: \(email), password: \(password), discapacidad: \(hasDisability)")
    }
}
