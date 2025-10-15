//
//  UserModel.swift
//  CSC2025
//
//  Created by Jesus Ortega on 11/10/25.
//

import Foundation

struct User: Identifiable,Equatable {
    var id = UUID()
    var name: String
    var profileIconName: String
    var email: String
    var password: String
    var hasDisability: Bool
    var nationality: Nationality
    var disabilities: [Disability]
    var language: Language
    
    static func == (lhs: User, rhs: User) -> Bool {
            return lhs.id == rhs.id
        }
}

enum Nationality {
    case mexican
    case american
    case french
    case portuguese
    case italian
}

enum Language: String{
    case spanish = "Spanish"
    case english = "English"
    case french = "French"
    case portuguese = "Portuguese"
    case italian = "Italian"
}

enum Disability {
    case visual
    case hearing
    case voice
    case movility
    case none
}
