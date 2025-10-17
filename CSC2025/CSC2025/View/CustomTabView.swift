//
//  CustomTabView.swift
//  Dan Figueroa 03/10/25
//  CSC2025
//

import SwiftUI

struct CustomTabView: View {
    @StateObject private var viewModel = ViewPrincipalViewModel()
    @StateObject private var locationManager = LocationManager()
    @Namespace private var animation
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var groupManager: GroupManager
    @EnvironmentObject var voiceOverManager: VoiceOverManager
    @StateObject private var messageManager: MessageManager
    @StateObject private var accessibilityManager = AccessibilityFocusManager()
    
    init() {
        let tempUserManager = UserManager()
        _messageManager = StateObject(wrappedValue: MessageManager(userManager: tempUserManager))
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Group {
                    switch viewModel.selectedTab {
                    case .inicio:
                        ViewPrincipal()
                            .environmentObject(viewModel)
                            .environmentObject(userManager)
                            .environmentObject(languageManager)
                            .environmentObject(groupManager)
                            .environmentObject(accessibilityManager)
                    case .explorar:
                        ExplorarView(modoMapaInicial: viewModel.mapaModoInicial)
                            .environmentObject(userManager)
                            .environmentObject(groupManager)
                            .environmentObject(locationManager)
                            .environmentObject(accessibilityManager)
                    case .grupos:
                        ClubesView(
                            userManager: userManager,
                            groupManager: groupManager,
                            messageManager: messageManager
                        )
                        .environmentObject(userManager)
                        .environmentObject(groupManager)
                        .environmentObject(accessibilityManager)
                    case .partidos:
                        PartidosView()
                            .environmentObject(userManager)
                            .environmentObject(groupManager)
                            .environmentObject(accessibilityManager)
                    case .perfil:
                        PerfilView()
                            .environmentObject(userManager)
                            .environmentObject(accessibilityManager)
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
                
                VStack {
                    Spacer()
                    CustomTabBarView(
                        selectedTab: $viewModel.selectedTab,
                        animation: animation
                    ).voiceOverAccessible(
                        label: "Navegación principal",
                        hint: "Desliza con un dedo para explorar las diferentes secciones de la aplicación"
                    )
                }
                .position(x: geo.size.width * 0.5, y: geo.size.height * 0.53)
            }
        }
        .environmentObject(viewModel)
        .environmentObject(locationManager)
        .environmentObject(messageManager)
        .environmentObject(accessibilityManager)
                .announceScreen("Aplicación MatchÜp cargada. Usa la barra de navegación inferior para explorar las diferentes secciones")
    }
}

#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let messageManager = MessageManager(userManager: userManager)
    let languageManager = LanguageManager()
    let locationManager = LocationManager()
    let voiceOverManager = VoiceOverManager()
    
    userManager.currentUser = userManager.defaultUsers.first
    
    return CustomTabView()
        .environmentObject(userManager)
        .environmentObject(groupManager)
        .environmentObject(messageManager)
        .environmentObject(languageManager)
        .environmentObject(locationManager)
        .environmentObject(voiceOverManager)
}

#Preview("Usuario con Discapacidad Visual") {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let messageManager = MessageManager(userManager: userManager)
    let languageManager = LanguageManager()
    let locationManager = LocationManager()
    let voiceOverManager = VoiceOverManager()
    
    if let visualUser = userManager.defaultUsers.first(where: { $0.disabilities.contains(.visual) }) {
        userManager.currentUser = visualUser
    }
    
    return CustomTabView()
        .environmentObject(userManager)
        .environmentObject(groupManager)
        .environmentObject(messageManager)
        .environmentObject(languageManager)
        .environmentObject(locationManager)
        .environmentObject(voiceOverManager)
}
