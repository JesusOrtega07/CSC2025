//
//  CSC2025App.swift
//  CSC2025
//
//  Created by Jesus Ortega on 19/09/25.
//

import SwiftUI
import AppIntents

@main
struct CSC2025App: App {
    @StateObject private var languageManager = LanguageManager()
    @StateObject private var userManager = UserManager()
    @StateObject private var groupManager: GroupManager
    @StateObject private var voiceOverManager = VoiceOverManager()
    
    init() {
        let userManager = UserManager()
        _userManager = StateObject(wrappedValue: userManager)
        _groupManager = StateObject(wrappedValue: GroupManager(userManager: userManager))
        MiAppShortcut.updateAppShortcutParameters()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(userManager)
                .environmentObject(languageManager)
                .environmentObject(groupManager)
                .environmentObject(voiceOverManager)
        }
    }
}
