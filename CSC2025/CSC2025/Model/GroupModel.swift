//
//  GroupModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import Foundation
import SwiftUI

struct GroupModel: Identifiable{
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
}

struct Comment:Identifiable {
    var id = UUID()
    var user: User
    var text: String
    var timestamp: Date
}

extension Nationality {
    var imageName: String {
        switch self {
        case .mexican: return "Español"
        case .american: return "Ingles"
        case .french: return "Frances"
        case .portuguese: return "Portugues"
        case .italian: return "Italiano"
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
        case .spanish: return "Español"
        case .english: return "Ingles"
        case .french: return "Frances"
        case .portuguese: return "Portugues"
        case .italian: return "Italiano"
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
