//
//  VoiceOverPromptView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 16/10/25.
//

import SwiftUI

struct VoiceOverPromptView: View {
    @EnvironmentObject var voiceOverManager: VoiceOverManager
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var languageManager: LanguageManager
        
    @State private var showSettingsAlert = false
        
    private var currentTranslation: [String: String] {
        infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones ?? [:]
    }
    
    private var title: String {
        currentTranslation["voiceover_prompt_title"] ?? "VoiceOver Recomendado"
    }
    
    private var message: String {
        currentTranslation["voiceover_prompt_message"] ?? "Para una mejor experiencia, recomendamos activar VoiceOver en Configuración."
    }
    
    private var activateButton: String {
        currentTranslation["activate_voiceover"] ?? "Activar VoiceOver"
    }
    
    private var skipButton: String {
        currentTranslation["skip"] ?? "Continuar sin activar"
    }
    
    private var settingsAlertTitle: String {
        currentTranslation["open_settings_title"] ?? "Abrir Configuración"
    }
    
    private var settingsAlertMessage: String {
        currentTranslation["open_settings_message"] ?? "Se abrirá la app de Configuración. Ve a Accesibilidad > VoiceOver y actívalo."
    }
    
    private var cancelButton: String {
        currentTranslation["cancel"] ?? "Cancelar"
    }
    
    private var openButton: String {
        currentTranslation["open_settings"] ?? "Abrir Configuración"
    }
    
    var body: some View {
            GeometryReader { geo in
                ZStack {
                    Color.black.opacity(0.8)
                        .ignoresSafeArea()
                
                    VStack(spacing: geo.size.height * 0.03) {
                        Image(systemName: "accessibility")
                            .font(.system(size: geo.size.width * 0.15))
                            .foregroundColor(.moradoMexicano)
                            .accessibilityHidden(true)
                        
                        Text(title)
                            .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.06))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .accessibilityAddTraits(.isHeader)
                        
                        Text(message)
                            .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.04))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, geo.size.width * 0.05)
                            .accessibilityLabel(message)
                        
                        VStack(spacing: geo.size.height * 0.015) {
                            CustomButton(
                                action: {
                                    showSettingsAlert = true
                                },
                                style: .standard(
                                    fontColor: .white,
                                    backgroundColor: .verdeMexicano,
                                    buttonName: activateButton,
                                    fontName: FontUtility.bold.name,
                                    fontSize: geo.size.width * 0.045,
                                    width: geo.size.width * 0.7,
                                    height: geo.size.height * 0.06
                                )
                            )
                            .accessibilityLabel(activateButton)
                            .accessibilityHint("Abre la configuración de accesibilidad para activar VoiceOver")
                            
                            CustomButton(
                                action: {
                                    voiceOverManager.skipVoiceOverPrompt()
                                },
                                style: .standard(
                                    fontColor: .white,
                                    backgroundColor: .clear,
                                    buttonName: skipButton,
                                    fontName: FontUtility.bold.name,
                                    fontSize: geo.size.width * 0.04,
                                    width: geo.size.width * 0.7,
                                    height: geo.size.height * 0.06
                                )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: geo.size.width * 0.025)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                            .accessibilityLabel(skipButton)
                            .accessibilityHint("Continúa usando la aplicación sin activar VoiceOver")
                        }
                    }
                    .padding(geo.size.width * 0.05)
                    .background(Color.moradoMexicano)
                    .cornerRadius(geo.size.width * 0.05)
                    .shadow(radius: 10)
                    .frame(width: geo.size.width * 0.85)
                }
                .accessibilityElement(children: .contain)
            }
            .alert(settingsAlertTitle, isPresented: $showSettingsAlert) {
                Button(cancelButton, role: .cancel) { }
                Button(openButton) {
                    voiceOverManager.openVoiceOverSettings()
                }
            } message: {
                Text(settingsAlertMessage)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    UIAccessibility.post(
                        notification: .announcement,
                        argument: "\(title). \(message)"
                    )
                }
            }
        }
}
