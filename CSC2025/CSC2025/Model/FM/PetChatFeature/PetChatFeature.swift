//
//  PetChatFeature.swift
//  CSC2025
//
//  Created by Jesus Ortega on 09/10/25.
//

import Foundation
internal import Combine
import FoundationModels
import SwiftUI

@MainActor
final class PetChatFeature: ObservableObject {
    let pet: HostPetEnum = .maple
    @Published private(set) var messages: [ChatMessage] = []
    private var session: LanguageModelSession
    private var isInitialized = false
    
    @Published var error: Error?
    @Published var isLoading = false
    
    init() {
        let petValue = pet
        self.session = LanguageModelSession(
            tools: [],
            instructions: Instructions { petValue.personality }
        )
    }
    
    func sendMessage(_ text: String) async throws {
        isLoading = true
        defer { isLoading = false }
        
        let userMessage = ChatMessage(role: .user, content: text, timestamp: Date())
        messages.append(userMessage)
        
        if !isInitialized {
            await initializePersonality()
            isInitialized = true
        }
        
        let stream = session.streamResponse(
            generating: String.self,
            includeSchemaInPrompt: false,
            options: GenerationOptions(
                sampling: .greedy
            )
        ) {
            "Responde al usuario manteniendo tu personalidad de \(pet.rawValue):"
            text
        }
        
        let assistantMessage = ChatMessage(role: .assistant, content: "", timestamp: Date())
        messages.append(assistantMessage)
        let lastIndex = messages.count - 1
        
        for try await partialResponse in stream {
            messages[lastIndex].content = partialResponse.content
        }
    }
    
    private func initializePersonality() async {
        let welcomeMessage = ChatMessage(
            role: .assistant,
            content: pet.welcomeMessage,
            timestamp: Date()
        )
        messages.append(welcomeMessage)
    }
    
    func clearConversation() {
        messages.removeAll()
        isInitialized = false
    }
    
    func prewarm() {
        session.prewarm()
    }
}

struct ChatMessage: Identifiable, Equatable {
    let id = UUID()
    let role: MessageRole
    var content: String
    let timestamp: Date
    
    enum MessageRole {
        case user
        case assistant
    }
}

// MARK: - Extensión para UI
extension ChatMessage.MessageRole {
    var isUser: Bool {
        self == .user
    }
    
    var backgroundColor: Color {
        switch self {
        case .user: return Color.blue
        case .assistant: return Color.green
        }
    }
    
    var textColor: Color {
        switch self {
        case .user: return Color.white
        case .assistant: return Color.black
        }
    }
}

// MARK: - Ejemplos de uso en SwiftUI

struct ChatViewTest: View {
    @StateObject private var chat = PetChatFeature()
    @State private var messageText = ""
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVStack {
                    ForEach(chat.messages) { message in
                        ChatBubble(message: message)
                    }
                }
            }
            
            HStack {
                TextField("Escribe tu mensaje...", text: $messageText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Button("Enviar") {
                    Task {
                        try await chat.sendMessage(messageText)
                        messageText = ""
                    }
                }
                .disabled(chat.isLoading || messageText.isEmpty)
            }
            .padding()
        }
        .onAppear {
            chat.prewarm()
        }
    }
}

struct ChatBubble: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.role.isUser {
                Spacer()
            }
            
            Text(message.content)
                .padding()
                .background(message.role.backgroundColor)
                .foregroundColor(message.role.textColor)
                .cornerRadius(16)
            
            if !message.role.isUser {
                Spacer()
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    ChatViewTest()
}
