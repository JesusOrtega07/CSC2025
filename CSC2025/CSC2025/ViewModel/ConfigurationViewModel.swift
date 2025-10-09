//
//  ConfigurationViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//

import SwiftUI
internal import Combine

class ConfigurationViewModel: ObservableObject {
    @Published var voiceOver: Bool = false
    @Published var subtitulos: Bool = false
    @Published var comunicacionTexto: Bool = false
    @Published var controlVoz: Bool = false
    @Published var noNecesito: Bool = true
    
    func saveConfiguration() {
        print("""
        Configuración guardada:
        - VoiceOver: \(voiceOver)
        - Subtítulos: \(subtitulos)
        - Comunicación por texto: \(comunicacionTexto)
        - Control por voz: \(controlVoz)
        - No necesito asistencia: \(noNecesito)
        """)
    }
}
