//
//  CSC2025App.swift
//  CSC2025
//
//  Created by Jesus Ortega on 19/09/25.
//

import SwiftUI

@main
struct CSC2025App: App {
    @StateObject private var languageManager = LanguageManager()
    var body: some Scene {
        WindowGroup {
            LogIn()
                .environmentObject(languageManager)
        }
    }
}
