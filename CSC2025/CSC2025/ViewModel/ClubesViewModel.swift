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
    
    private let userManager: UserManager
    private let groupManager: GroupManager
    
    init(userManager: UserManager, groupManager: GroupManager) {
        self.userManager = userManager
        self.groupManager = groupManager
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
