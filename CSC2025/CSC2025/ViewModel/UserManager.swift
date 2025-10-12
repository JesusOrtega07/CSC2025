//
//  UserManager.swift
//  CSC2025
//
//  Created by Dan Figueroa on 12/10/25.
//

import Foundation
import SwiftUI
internal import Combine

class UserManager: ObservableObject {
    @Published var currentUser: User?

    private let defaultUsers: [User] = [
        User(
            name: "Ana García",
            profileIconName: "user1",
            email: "ana@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .mexican,
            disabilities: [.visual],
            language: .spanish,
            ubicacion: ["Ciudad de México"]
        ),
        User(
            name: "John Smith",
            profileIconName: "user2",
            email: "john@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .american,
            disabilities: [],
            language: .english,
            ubicacion: ["New York"]
        )
    ]
    
    func login(email: String, password: String) -> Bool {
        if let user = defaultUsers.first(where: {
            $0.email.lowercased() == email.lowercased() && $0.password == password
        }) {
            currentUser = user
            return true
        }
        return false
    }
    
    func getUserByEmail(_ email: String) -> User? {
        return defaultUsers.first { $0.email.lowercased() == email.lowercased() }
    }
}
