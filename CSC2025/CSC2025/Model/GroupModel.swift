//  GroupModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import Foundation
import SwiftUI

struct GroupModel: Identifiable,Equatable {
    
    var id = UUID()
    var name: String
    var creator: User
    var creationDate: Date
    var members: [User]
    var description: String
    var comments: [Comment]
    var language: Language
    var nationality: Nationality
    var groupIconName: String
    var coordenadas: (lat: Double, lon: Double)
    
    static func == (lhs: GroupModel, rhs: GroupModel) -> Bool {
            return lhs.id == rhs.id
        }
}

struct Comment: Identifiable ,Equatable{
    var id = UUID()
    var user: User
    var text: String
    var timestamp: Date
    static func == (lhs: Comment, rhs: Comment) -> Bool {
            return lhs.id == rhs.id
        }
}

extension Nationality {
    var imageName: String {
        switch self {
        case .mexican: return "mexican_flag"
        case .american: return "american_flag"
        case .french: return "french_flag"
        case .portuguese: return "portuguese_flag"
        case .italian: return "italian_flag"
        }
    }
    
    var displayName: String {
        switch self {
        case .mexican: return "Mexicano"
        case .american: return "Americano"
        case .french: return "Francés"
        case .portuguese: return "Portugués"
        case .italian: return "Italiano"
        }
    }
}

extension Language {
    var imageName: String {
        switch self {
        case .spanish: return "spanish_lang"
        case .english: return "english_lang"
        case .french: return "french_lang"
        case .portuguese: return "portuguese_lang"
        case .italian: return "italian_lang"
        }
    }
    
    var displayName: String {
        switch self {
        case .spanish: return "Español"
        case .english: return "English"
        case .french: return "Français"
        case .portuguese: return "Português"
        case .italian: return "Italiano"
        }
    }
}

extension GroupModel {
    var memberCount: Int {
        return members.count
    }
}
