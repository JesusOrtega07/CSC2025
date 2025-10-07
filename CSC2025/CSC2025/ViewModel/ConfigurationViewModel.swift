//
//  ConfigurationViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import Foundation
internal import Combine

class ConfigurationViewModel: ObservableObject {
    
    @Published var voiceOver = false
    @Published var subtitulos = false
    @Published var comunicacionTexto = false
    @Published var controlVoz = false
    @Published var noNecesito = true
    
    func saveConfiguration() {
        print("""
        Configuración guardada:
        VoiceOver: \(voiceOver)
        Subtítulos: \(subtitulos)
        Comunicación Texto: \(comunicacionTexto)
        Control Voz: \(controlVoz)
        No Necesito: \(noNecesito)
        """)
    }
}

