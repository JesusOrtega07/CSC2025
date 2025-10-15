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
    
    var body: some View {
        GeometryReader { geometry in
            HStack {
                if (petChatMessage?.role.isUser == true) {
                    Spacer()
                }
                
                if (petChatMessage?.role.isUser == false || petChatMessage == nil){
                    Image(user)
                        .desing(color: petChatMessage?.role.mainColor ?? color, width: geometry.size.width * 0.2, height: geometry.size.height * 0.3)
                }
//                    .resizable()
//                    .scaledToFill()
//                    .frame(width: geometry.size.width * 0.3)
//                    .bubbleGlassEffect(color: , width: geometry.size.width * 0.2, height: )
                    //.border(Color.red)
                
                ZStack(alignment: .bottomTrailing) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(petChatMessage?.content ?? content)
                            .foregroundStyle(Color.white)
                        
                        if translationState.isLoading {
                            ProgressView()
                                .scaleEffect(0.8)
                                .foregroundColor(.white)
                        } else if translationState.isTranslated && !translationState.translatedText.isEmpty {
                            Text(translationState.translatedText)
                                .foregroundStyle(Color.white.opacity(0.9))
                                .font(.subheadline)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(color)
                    )
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: translationState.isTranslated)
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: translationState.isLoading)
                    
                    if petChatMessage == nil{
                        Button(action: {
                            Task {
                                await translationState.toggleTranslation(
                                    content: content,
                                    userMainLanguage: userMainLanguage,
                                    senderLanguage: senderLanguage
                                )
                            }
                        }) {
                            Image(translationState.isTranslated ? "translate" : "translate")
                                .resizable()
                                .scaledToFit()
                                .padding(10)
                                .frame(maxWidth: geometry.size.width * 0.15)
                                .overlay {
                                    if translationState.isLoading {
                                        ProgressView()
                                            .scaleEffect(0.6)
                                    }
                                }
                        }
                        .padding([.bottom, .trailing], 2)
                        .disabled(!translationState.isTranslationReady || translationState.isLoading)
                        .opacity((translationState.isTranslationReady && !translationState.isLoading) ? 1.0 : 0.5)
                    }
                }
                .fixedSize(horizontal: false, vertical: true)
                
                if (petChatMessage?.role.isUser == true && petChatMessage != nil){
                    Image(user)
                        .desing(color: petChatMessage?.role.mainColor ?? color, width: geometry.size.width * 0.2, height: geometry.size.height * 0.3)
                }
                if (petChatMessage?.role.isUser == false) {
                    Spacer()
                }
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onAppear {
                Task {
                    await preloadTranslation()
                }
            }
        }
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
    func desing(color: Color, width: CGFloat, height: CGFloat) -> some View {
        self
            .resizable()
            .scaledToFill()
            .frame(width: width, height: height)
            .bubbleGlassEffect(color: color, width: width, height: height)
    }
}


extension View {
    func bubbleGlassEffect(color: Color, width: CGFloat, height: CGFloat) -> some View {
        self
            .frame(maxWidth: width, maxHeight: height)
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
                                endRadius: width * 0.3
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
    HuddleChatMessageComponent(content: "This is a place holder who is now a prove to show if the translation work", petChatMessage: nil, color: .lila, user: "memoji4", senderLanguage: Language.english.rawValue, userMainLanguage: Language.spanish.rawValue)
        .frame(width: 340,height: 200)
    
}

