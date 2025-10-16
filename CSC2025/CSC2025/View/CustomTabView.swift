//
//  CustomTabView.swift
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
    @StateObject private var messageManager: MessageManager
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
                    case .explorar:
                        ExplorarView(modoMapaInicial: viewModel.mapaModoInicial)
                            .environmentObject(userManager)
                            .environmentObject(groupManager)
                            .environmentObject(locationManager)
                    case .grupos:
                        ClubesView(
                            userManager: userManager,
                            groupManager: groupManager,
                            messageManager: messageManager
                        )
                        .environmentObject(userManager)
                        .environmentObject(groupManager)
                    case .partidos:
                        PartidosView()
                            .environmentObject(userManager)
                            .environmentObject(groupManager)
                    case .perfil:
                        PerfilView()
                            .environmentObject(userManager)
    
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
                
                VStack {
                    Spacer()
                    CustomTabBarView(
                        selectedTab: $viewModel.selectedTab,
                        animation: animation
                    )
                }
                .position(x: geo.size.width * 0.5, y: geo.size.height * 0.53)
            }
        }
        .environmentObject(viewModel)
        .environmentObject(locationManager)
        .environmentObject(messageManager)
    }
}

#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let messageManager = MessageManager(userManager: userManager)
    let languageManager = LanguageManager()
    let locationManager = LocationManager()
    
    return CustomTabView()
        .environmentObject(userManager)
        .environmentObject(groupManager)
        .environmentObject(messageManager)
        .environmentObject(languageManager)
        .environmentObject(locationManager)
}
