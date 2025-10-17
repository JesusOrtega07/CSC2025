//
//  ContentView.swift
//  CSC2025
//
//  Created by Jesus Ortega on 19/09/25.
//


import SwiftUI

struct ContentView: View {
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var groupManager: GroupManager
    @EnvironmentObject var voiceOverManager: VoiceOverManager
    
    var body: some View {
        ZStack {
            if userManager.currentUser != nil {
                CustomTabView()
                    .environmentObject(userManager)
                    .environmentObject(languageManager)
                    .environmentObject(groupManager)
                    .environmentObject(voiceOverManager)
                if voiceOverManager.shouldShowVoiceOverPrompt {
                    VoiceOverPromptView()
                        .environmentObject(voiceOverManager)
                        .environmentObject(userManager)
                        .environmentObject(languageManager)
                        .zIndex(999)
                }
            } else {
                LogIn()
                    .environmentObject(userManager)
                    .environmentObject(languageManager)
                    .environmentObject(groupManager)
                    .environmentObject(voiceOverManager)
            }
        }
        .onAppear {
            if let currentUser = userManager.currentUser {
                print("🔍 Verificando VoiceOver para usuario: \(currentUser.name)")
                print("🔍 Discapacidades: \(currentUser.disabilities)")
                print("🔍 VoiceOver activado en sistema: \(UIAccessibility.isVoiceOverRunning)")
                
                voiceOverManager.checkAndPromptForVoiceOver(user: currentUser)
                
                print("🔍 Mostrar prompt: \(voiceOverManager.shouldShowVoiceOverPrompt)")
            }
        }
        .onChange(of: userManager.currentUser) { oldUser, newUser in
            if let newUser = newUser {
                print("🔄 Usuario cambiado: \(newUser.name)")
                voiceOverManager.checkAndPromptForVoiceOver(user: newUser)
                print("🔍 Mostrar prompt después de cambio: \(voiceOverManager.shouldShowVoiceOverPrompt)")
            }
        }
    }
}
