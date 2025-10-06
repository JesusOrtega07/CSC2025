//
//  Configuration.swift
//  CSC2025
//
//  Created by Dan Figueroa on 04/10/25.
//

import SwiftUI
import SwiftUI

struct Configuration: View {
    @State private var voiceOver = false
    @State private var subtitulos = false
    @State private var comunicacionTexto = false
    @State private var controlVoz = false
    @State private var noNecesito = true
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.white
                VStack(spacing: geo.size.height * 0.025) {
                    
                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["config_title"] ?? "Configura tu experiencia")
                        .font(.custom("Poppins", size: geo.size.width * 0.065))
                        .bold()
                        .multilineTextAlignment(.center)
                        .foregroundColor(.moradoMexicano)
                        .padding(.bottom, geo.size.height * 0.025)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    
                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["config_subtitle"] ?? "Selecciona lo que necesites. Siempre podrás cambiarlo.")
                        .font(.custom("Poppins", size: geo.size.width * 0.035))
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, geo.size.width * 0.08)
                        .padding(.bottom, geo.size.height * 0.025)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    AccessibilityOption(
                        imageName: "figure.walk",
                        key: "voiceover",
                        isOn: $voiceOver
                    )
                    .environmentObject(languageManager)
                    
                    AccessibilityOption(
                        imageName: nil,
                        key: "subtitles",
                        isOn: $subtitulos
                    )
                    .environmentObject(languageManager)
                    
                    AccessibilityOption(
                        imageName: nil,
                        key: "text_communication",
                        isOn: $comunicacionTexto
                    )
                    .environmentObject(languageManager)
                    
                    AccessibilityOption(
                        imageName: nil,
                        key: "voice_control",
                        isOn: $controlVoz
                    )
                    .environmentObject(languageManager)
                    
                    AccessibilityOption(
                        imageName: nil,
                        key: "no_need",
                        isOn: $noNecesito
                    )
                    .environmentObject(languageManager)
                    
                    Spacer()
                    
                    CustomButton(
                        action: {
                            print("Configuración guardada")
                        },
                        style: .standard(
                            fontColor: .white,
                            backgroundColor: .verdeMexicano,
                            buttonName: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["continue"] ?? "Continuar",
                            fontName: "Rammetto One",
                            fontSize: geo.size.width * 0.04,
                            width: geo.size.width * 0.45,
                            height: geo.size.height * 0.06
                        )
                    )
                    .padding(.bottom, geo.size.height * 0.05)
                }
                .padding(.top, geo.size.height * 0.06)
                .padding()
            }
        }
    }
}

#Preview {
    Configuration()
        .environmentObject(LanguageManager())
}
