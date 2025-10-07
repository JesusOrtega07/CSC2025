//
//  File.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//

import Foundation
internal import Combine

class LogInViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage: String? = nil
    
    func login() {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Campos vacíos"
            return
        }
        print("Login con email: \(email), password: \(password)")
    }
}
