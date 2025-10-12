//
//  SwiftUIView.swift
//  CSC2025
//
//  Created by Jesus Ortega on 08/10/25.
//

import SwiftUI

struct HuddleChatMessageComponent: View {
    let content: String
    let petContent: ChatMessage? = nil
    let color: Color
    let user: String
    let senderLanguage: String
    let userMainLanguage: String
    @State private var isTranslated: Bool = false
    @State private var translatedText: String = ""
    @State private var isLoading: Bool = false
    @State private var isTranslationReady: Bool = false
    
    var body: some View {
        GeometryReader { geometry in
            HStack {
                Image(user)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width * 0.3)
                    .bubbleGlassEffect(color: .lila, width: geometry.size.width * 0.2, height: geometry.size.height * 0.3)
                    .border(Color.red)
                
                ZStack(alignment: .bottomTrailing) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(content)
                            .foregroundStyle(Color.white)
                        
                        if isLoading {
                            ProgressView()
                                .scaleEffect(0.8)
                                .foregroundColor(.white)
                        } else if isTranslated && !translatedText.isEmpty {
                            Text(translatedText)
                                .foregroundStyle(Color.white.opacity(0.9))
                                .font(.subheadline)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(color)
                    )
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: isTranslated)
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: isLoading)
                    
                    Button(action: {
                        Task {
                            await toggleTranslation()
                        }
                    }) {
                        Image(isTranslated ? "translate" : "translate")
                            .resizable()
                            .scaledToFit()
                            .padding(10)
                            .frame(maxWidth: geometry.size.width * 0.15)
                            .overlay {
                                if isLoading {
                                    ProgressView()
                                        .scaleEffect(0.6)
                                }
                            }
                    }
                    .padding([.bottom, .trailing], 2)
                    .disabled(!isTranslationReady || isLoading)
                    .opacity((isTranslationReady && !isLoading) ? 1.0 : 0.5)
                }
                .fixedSize(horizontal: false, vertical: true)
                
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
        guard !isTranslationReady else { return }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            let result = try await fmTranslation(
                text: content,
                userMainLanguage: userMainLanguage,
                senderLanguage: senderLanguage
            )
            translatedText = result
            withAnimation {
                isTranslationReady = true
            }
        } catch {
            print("Error en pre-carga de traducción: \(error)")
            translatedText = "Error en traducción"
            isTranslationReady = true
        }
    }
    
    private func toggleTranslation() async {
        guard isTranslationReady else { return }
        
        if isTranslated {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                isTranslated = false
            }
        } else {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                isTranslated = true
            }
        }
    }
    
    private func fmTranslation(text: String, userMainLanguage: String, senderLanguage: String) async throws -> String {
        let translator = SimpleTranslator(
            sourceText: text,
            from: senderLanguage,
            to: userMainLanguage
        )
        
        try await translator.translate()
        return translator.result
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
    HuddleChatMessageComponent(content: "This is a place holder who is now a prove to show if the translation worked ", color: .lila, user: "memoji4", senderLanguage: "English", userMainLanguage: "Spanish")
        .frame(width: 340,height: 200)
    
}
