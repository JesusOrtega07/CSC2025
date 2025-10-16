//
//  Message.swift
//  CSC2025
//
//  Created by Dan Figueroa on 15/10/25.
//

import Foundation

struct Message: Identifiable, Equatable, Hashable {
    var id = UUID()
    var groupId: UUID
    var sender: User
    var text: String
    var timestamp: Date
    
    static func == (lhs: Message, rhs: Message) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
