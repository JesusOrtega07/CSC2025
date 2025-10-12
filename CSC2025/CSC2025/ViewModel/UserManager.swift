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
    
    private let referenciaLat = 14.8768616736667
    private let referenciaLon = -92.25861461636524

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
            coordenadas: (14.8768616736667, -92.25861461636524)
        ),
        User(
            name: "Carlos López",
            profileIconName: "user3",
            email: "carlos@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish,
            coordenadas: (14.878, -92.260)
        ),
        User(
            name: "María Rodríguez",
            profileIconName: "user4",
            email: "maria@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .mexican,
            disabilities: [.movility],
            language: .spanish,
            coordenadas: (14.880, -92.255)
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
            coordenadas: (14.890, -92.270)
        ),
        User(
            name: "Sophie Martin",
            profileIconName: "user5",
            email: "sophie@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .french,
            disabilities: [.hearing],
            language: .french,
            coordenadas: (14.900, -92.240)
        ),
        User(
            name: "Luisa Silva",
            profileIconName: "user6",
            email: "luisa@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .portuguese,
            disabilities: [],
            language: .portuguese,
            coordenadas: (14.850, -92.200)
        ),
        User(
            name: "Marco Russo",
            profileIconName: "user7",
            email: "marco@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .italian,
            disabilities: [.visual, .movility],
            language: .italian,
            coordenadas: (14.920, -92.300)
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
    
    func calcularDistancia(from coordenadas1: (lat: Double, lon: Double),
                          to coordenadas2: (lat: Double, lon: Double)) -> Double {
        let latDiff = coordenadas2.lat - coordenadas1.lat
        let lonDiff = coordenadas2.lon - coordenadas1.lon
        return sqrt(latDiff * latDiff + lonDiff * lonDiff) * 111.32 // Aproximación en km
    }
}
