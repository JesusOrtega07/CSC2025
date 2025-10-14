//
//  ViewPrincipal+Extension.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//

import SwiftUI
internal import _LocationEssentials

// MARK: - Group Management Extension
extension ViewPrincipal {
    
    public func updateGroupsWithAnimation() {
        withAnimation(.easeInOut(duration: 0.3)) {
            isUpdatingGroups = true
            currentGroups = getFilteredGroups()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            isUpdatingGroups = false
        }
    }
    
    public func getFilteredGroups() -> [GroupModel] {
        switch viewModel.selectedFilter {
        case "Cerca de ti":
            if let userLocation = locationManager.userLocation {
                return groupManager.getGroupsSortedByDistance(
                    from: (userLocation.latitude, userLocation.longitude)
                ).prefix(4).map { $0 }
            } else {
                return Array(groupManager.groups.prefix(4))
            }
        case "Amigos":
            if let currentUser = userManager.currentUser {
                return groupManager.getGroupsForUser(currentUser)
            } else {
                return []
            }
        case "Todos":
            return groupManager.groups
        default:
            return groupManager.groups
        }
    }
}
