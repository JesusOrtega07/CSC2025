//
//  ClubesViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//


import Foundation
import SwiftUI
internal import Combine

class ClubesViewModel: ObservableObject {
    @Published var showingExplore = false
    @Published var isLoading = false
    
    public let userManager: UserManager
    public let groupManager: GroupManager
    public let messageManager: MessageManager
    
    init(userManager: UserManager, groupManager: GroupManager, messageManager: MessageManager) {
        self.userManager = userManager
        self.groupManager = groupManager
        self.messageManager = messageManager 
    }
    
    var userGroups: [GroupModel] {
        if let currentUser = userManager.currentUser {
            return groupManager.getGroupsForUser(currentUser)
        } else {
            return []
        }
    }
    
    var currentUser: User? {
        return userManager.currentUser
    }
    
    func exploreGroups() {
        showingExplore = true
    }
    
    func refreshGroups() {
        objectWillChange.send()
    }
}
