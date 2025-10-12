//
//  LogInViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.


import Foundation
import SwiftUI
internal import Combine

class LogInViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String = ""
    @Published var showError: Bool = false

    func login(userManager: UserManager) {
        if userManager.login(email: email, password: password) {
            withAnimation(.easeInOut) {
                isLoggedIn = true
            }
        } else {
            errorMessage = "Email o contraseña incorrectos"
            showError = true
        }
    }
}
