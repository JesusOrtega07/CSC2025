//
//  VoiceOverManager.swift
//  CSC2025
//
//  Created by Dan Figueroa on 16/10/25.
//
import Foundation
import SwiftUI
import UIKit
internal import Combine

class VoiceOverManager: ObservableObject {
    @Published var isVoiceOverRunning: Bool = false
    @Published var shouldShowVoiceOverPrompt: Bool = false
    @Published var hasCheckedOnAppLaunch: Bool = false
    
    init() {
        checkVoiceOverStatus()
        setupObservers()
    }
    
    func checkVoiceOverStatus() {
        DispatchQueue.main.async {
            self.isVoiceOverRunning = UIAccessibility.isVoiceOverRunning
        }
    }
    
    private func setupObservers() {

        NotificationCenter.default.addObserver(
            forName: UIAccessibility.voiceOverStatusDidChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.isVoiceOverRunning = UIAccessibility.isVoiceOverRunning
            if UIAccessibility.isVoiceOverRunning {
                self?.shouldShowVoiceOverPrompt = false
            }
        }
    }
    
    func checkAndPromptForVoiceOver(user: User?) {
        guard let user = user else { return }
        
        let hasVisualDisability = user.disabilities.contains(.visual)
        let voiceOverRunning = UIAccessibility.isVoiceOverRunning
        
        if hasVisualDisability && !voiceOverRunning && !hasCheckedOnAppLaunch {
            shouldShowVoiceOverPrompt = true
            hasCheckedOnAppLaunch = true
        } else {
            shouldShowVoiceOverPrompt = false
        }
    }
    
    func openVoiceOverSettings() {
        print("📍 Abriendo Settings generales del iPhone")
        if let url = URL(string: "App-Prefs:root=General") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
                return
            }
        }
        

    }
    
    func skipVoiceOverPrompt() {
        shouldShowVoiceOverPrompt = false
        hasCheckedOnAppLaunch = true
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
