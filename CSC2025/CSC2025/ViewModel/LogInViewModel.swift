//
//  LogInViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//

import Foundation
import SwiftUI
internal import Combine

class LogInViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoggedIn: Bool = false

    func login() {
        print("Login con email: \(email), password: \(password)")
        withAnimation(.easeInOut) {
            isLoggedIn = true
        }
    }
}
