//
//  ChatIndividualViewModel.swift
//  CSC2025
//

import Foundation
import SwiftUI
internal import Combine

class ChatIndividualViewModel: ObservableObject {
    @Published var messages: [Message] = []
    @Published var newMessageText: String = ""
    @Published var isLoading = false
    @Published var showVideoCall = false
    
    let group: GroupModel
    private let messageManager: MessageManager
    private let userManager: UserManager
    
    init(group: GroupModel, messageManager: MessageManager, userManager: UserManager) {
        self.group = group
        self.messageManager = messageManager
        self.userManager = userManager
        loadMessages()
    }
    
    var groupName: String {
        group.name
    }
    
    var memberImages: [User] {
        group.members
    }
    
    var currentUser: User? {
        userManager.currentUser
    }
    
    func loadMessages() {
        messages = messageManager.getMessages(for: group.name)
        print("Mensajes cargados para \(group.name): \(messages.count)") 
    }
    
    func sendMessage() {
        guard !newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              let currentUser = currentUser else { return }
        
        messageManager.sendMessage(to: group.name, text: newMessageText, sender: currentUser)
        newMessageText = ""
        loadMessages()
    }
    
    func startVideoCall() {
        showVideoCall = true
    }
    
    func closeVideoCall() {
        showVideoCall = false
    }
    
    func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter.string(from: date)
    }
}
