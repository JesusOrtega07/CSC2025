//
//  SwiftUIView.swift
//  CSC2025
//
//  Created by Jesus Ortega on 08/10/25.
//

import SwiftUI
import Foundation
internal import Combine

@MainActor
class TranslationState: ObservableObject {
    @Published var isTranslated: Bool = false
    @Published var translatedText: String = ""
    @Published var isLoading: Bool = false
    @Published var isTranslationReady: Bool = false
    
    
    private var translationTask: Task<Void, Never>?
    
    func toggleTranslation(content: String, userMainLanguage: String, senderLanguage: String) async {
        // Cancelar cualquier traducción en curso
        translationTask?.cancel()
        
        translationTask = Task { @MainActor in
            guard isTranslationReady else { return }
            
            if isTranslated {
                isTranslated = false
            } else {
                await performTranslation(
                    content: content,
                    userMainLanguage: userMainLanguage,
                    senderLanguage: senderLanguage
                )
            }
        }
        
        await translationTask?.value
    }
    
    private func performTranslation(content: String, userMainLanguage: String, senderLanguage: String) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let result = try await fmTranslation(
                text: content,
                userMainLanguage: userMainLanguage,
                senderLanguage: senderLanguage
            )
            
            // Verificar que la tarea no fue cancelada
            guard !Task.isCancelled else { return }
            
            translatedText = result
            isTranslated = true
        } catch {
            print("Error en traducción: \(error)")
            translatedText = "Error en traducción"
            isTranslated = true
        }
    }
    
    func fmTranslation(text: String, userMainLanguage: String, senderLanguage: String) async throws -> String {
        let translator = SimpleTranslator(
            sourceText: text,
            from: senderLanguage,
            to: userMainLanguage
        )
        
        try await translator.translate()
        return translator.result
    }
}

struct HuddleChatMessageComponent: View {
    let content: String
    let isPerson: Bool = true
    let petChatMessage: PetChatMessage?
    let color: Color
    let user: String
    let senderLanguage: String
    let userMainLanguage: String
    
    @StateObject private var translationState = TranslationState()
    
    var isUser: Bool { petChatMessage?.role.isUser == true}
    
    var body: some View {
        HStack {
            
            if !isUser{
                Image(CurrentHostService.shared.getCurrentPetProfileIconName())
                    .desing(color: CurrentHostService.shared.gerCurrentPetMainColor())
            }
            ZStack(alignment: .bottomTrailing) {
                VStack(alignment: isUser ? .trailing : .leading){
                    VStack(alignment: .leading, spacing: 8) {
                        Text(petChatMessage?.content ?? content)
                            .foregroundStyle(Color.white)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        if translationState.isLoading {
                            HStack {
                                Spacer()
                                ProgressView().tint(.white)
                            }
                        } else if translationState.isTranslated && !translationState.translatedText.isEmpty {
                            Text(translationState.translatedText)
                                .foregroundStyle(.white.opacity(0.8))
                                .font(.subheadline)
                                .transition(.opacity)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(isUser ? color.gradient : CurrentHostService.shared.gerCurrentPetMainColor().gradient)
                )
                
                
                
                if translationState.isTranslationReady && !translationState.isLoading {
                    Button {
                        Task {
                            await translationState.toggleTranslation(
                                content: petChatMessage?.content ?? content,
                                userMainLanguage: userMainLanguage,
                                senderLanguage: senderLanguage
                            )
                        }
                    } label: {
                        Label("Traducir", systemImage: "globe")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    .buttonStyle(.plain)
                    .transition(.opacity)
                    .padding(.trailing, 13)
                    .padding(.bottom, 7)
                }
            }
            .frame(maxWidth: .infinity, alignment: isUser ? .trailing : .leading)
            
            if isUser{
                Image("user5")
                    .desing(color: color)
            }
            
        }
        .padding(.horizontal)
        .padding(.vertical, 20)
        .onAppear { Task { await preloadTranslation() } }
    
    }
    
    private func preloadTranslation() async {
        guard !translationState.isTranslationReady,
                  !(petChatMessage?.role.isUser == false && content.isEmpty) else { return }
        
        translationState.isLoading = true
        defer { translationState.isLoading = false }
        
        do {
            let result = try await translationState.fmTranslation(
                text: content,
                userMainLanguage: userMainLanguage,
                senderLanguage: senderLanguage
            )
            translationState.translatedText = result
            withAnimation {
                translationState.isTranslationReady = true
            }
        } catch {
            print("Error en pre-carga de traducción: \(error)")
            translationState.translatedText = "Error en traducción"
            translationState.isTranslationReady = true
        }
    }
}


extension AnyTransition {
    static var slideAndFade: AnyTransition {
        .asymmetric(
            insertion: .move(edge: .bottom).combined(with: .opacity),
            removal: .move(edge: .top).combined(with: .opacity)
        )
    }
}

extension Image {
    func desing(color: Color) -> some View {
        self
            .resizable()
            .scaledToFill()
            .frame(maxWidth: 60)
            .bubbleGlassEffect(color: color)
    }
}


extension View {
    func bubbleGlassEffect(color: Color) -> some View {
        self
            .frame(maxWidth: 60, maxHeight: 60)
            .padding()
            .background(
                ZStack {
                    Circle()
                        .fill(color)
                        .opacity(0.4)

                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    color.opacity(0.8),
                                    color.opacity(0.3),
                                    color.opacity(0.1)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    Circle()
                        .stroke(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.5),
                                    .clear,
                                    .white.opacity(0.2)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                    Circle()
                        .fill(
                            RadialGradient(
                                gradient: Gradient(colors: [
                                    .white.opacity(0.3),
                                    .clear
                                ]),
                                center: .center,
                                startRadius: 0,
                                endRadius: 0.3
                            )
                        )
                        .blur(radius: 2)
                }
                .compositingGroup()
                .shadow(color: color.opacity(0.3), radius: 10, x: 5, y: 5)
                .shadow(color: .white.opacity(0.2), radius: 10, x: -5, y: -5)
            )
    }
}




#Preview {
    HuddleChatMessageComponent(content: "This is a place holder who is now a prove to show if the translation work", petChatMessage: nil, color: .lila, user: "memoji4", senderLanguage: Language.english.displayName, userMainLanguage: Language.spanish.displayName)
        .frame(width: 340,height: 200)
    
}

