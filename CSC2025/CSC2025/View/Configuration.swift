//
//  Configuration.swift
//  CSC2025
//
//  Created by Dan Figueroa on 04/10/25.
//
import SwiftUI

struct Configuration: View {
    @StateObject private var ConfigurationVM = ConfigurationViewModel()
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
                    
                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["config_subtitle"] ?? "Selecciona lo que necesites. Siempre podrás cambiarlo.")
                        .font(.custom("Poppins", size: geo.size.width * 0.035))
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, geo.size.width * 0.08)
                        .padding(.bottom, geo.size.height * 0.025)
                    
                    AccessibilityOption(imageName: "voiceover", key: "voiceover", isOn: $ConfigurationVM.voiceOver)
                    AccessibilityOption(imageName: nil, key: "subtitles", isOn: $ConfigurationVM.subtitulos)
                    AccessibilityOption(imageName: nil, key: "text_communication", isOn: $ConfigurationVM.comunicacionTexto)
                    AccessibilityOption(imageName: nil, key: "voice_control", isOn: $ConfigurationVM.controlVoz)
                    AccessibilityOption(imageName: nil, key: "no_need", isOn: $ConfigurationVM.noNecesito)
                    
                    Spacer()
                    
                    CustomButton(
                        action: { ConfigurationVM.saveConfiguration() },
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
