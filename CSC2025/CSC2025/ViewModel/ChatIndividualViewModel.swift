//
//  ChatIndividualViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//
import Foundation
import SwiftUI
internal import Combine

class ChatIndividualViewModel: ObservableObject {
    @Published var group: GroupModel?
    @Published var isLoading = false
    @Published var showVideoCall = false
    
    init(group: GroupModel? = nil) {
        self.group = group
    }
    
    var groupName: String {
        group?.name ?? "Grupo"
    }
    
    var memberImages: [User] {
        group?.members ?? []
    }
    
    func startVideoCall() {
        showVideoCall = true
    }
    
    func closeVideoCall() {
        showVideoCall = false
    }
}
