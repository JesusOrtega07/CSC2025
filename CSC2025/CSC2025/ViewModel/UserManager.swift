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

    public let defaultUsers: [User] = [
        User(
            name: "Dan",
            profileIconName: "user1",
            email: "Dan@matchup.com",
            password: "123",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish
        ),
        User(
            name: "Jesus",
            profileIconName: "user5",
            email: "Jesus@matchup.com",
            password: "123",
            hasDisability: true,
            nationality: .mexican,
            disabilities: [.visual],
            language: .spanish
        ),
        User(
            name: "María",
            profileIconName: "user3",
            email: "maria@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .mexican,
            disabilities: [.movility],
            language: .spanish
        ),
        User(
            name: "John",
            profileIconName: "user4",
            email: "john@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .american,
            disabilities: [],
            language: .english
        ),
        User(
            name: "Sophie",
            profileIconName: "user5",
            email: "sophie@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .french,
            disabilities: [.hearing],
            language: .french
        ),
        User(
            name: "Luisa",
            profileIconName: "user6",
            email: "luisa@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .portuguese,
            disabilities: [],
            language: .Português
        ),
        User(
            name: "Marco",
            profileIconName: "user7",
            email: "marco@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .chino,
            disabilities: [.visual, .movility],
            language: .中文
        ),
        User(
            name: "Elena",
            profileIconName: "user8",
            email: "elena@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish
        ),
        User(
            name: "David",
            profileIconName: "user9",
            email: "david@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .american,
            disabilities: [.voice],
            language: .english
        ),
        User(
            name: "Isabella",
            profileIconName: "user10",
            email: "isabella@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .chino,
            disabilities: [],
            language: .中文
        ),
        User(
            name: "Pierre",
            profileIconName: "user11",
            email: "pierre@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .french,
            disabilities: [.hearing],
            language: .french
        ),
        User(
            name: "Miguel",
            profileIconName: "user12",
            email: "miguel@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish
        ),
        User(
            name: "Sara",
            profileIconName: "user13",
            email: "sara@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .american,
            disabilities: [.movility],
            language: .english
        ),
        User(
            name: "Antonio",
            profileIconName: "user14",
            email: "antonio@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .portuguese,
            disabilities: [],
            language: .Português
        ),
        User(
            name: "Claire",
            profileIconName: "user15",
            email: "claire@matchup.com",
            password: "password123",
            hasDisability: true,
            nationality: .french,
            disabilities: [.visual],
            language: .french
        ),
        User(
            id: UUID(),
            name: "Meliza",
            profileIconName: "meliza_profile",
            email: "meliza@matchup.com",
            password: "password123",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish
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
        return sqrt(latDiff * latDiff + lonDiff * lonDiff) * 111.32
    }
}
