//
//  CustomTabView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import SwiftUI

struct CustomTabView: View {
    @StateObject private var viewModel = ViewPrincipalViewModel()
    @StateObject private var locationManager = LocationManager() 
    @Namespace private var animation
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var groupManager: GroupManager
    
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
                            groupManager: groupManager
                        )
                        .environmentObject(userManager)
                        .environmentObject(groupManager)
                    case .partidos:
                        PartidosView()
                            .environmentObject(userManager)
                            .environmentObject(groupManager)
                    case .perfil:
                        ExplorarView(modoMapaInicial: .both)
                            .environmentObject(userManager)
                            .environmentObject(groupManager)
                            .environmentObject(locationManager)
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
    }
}

#Preview {
    CustomTabView()
        .environmentObject(UserManager())
        .environmentObject(LanguageManager())
        .environmentObject(GroupManager(userManager: UserManager()))
        .environmentObject(LocationManager())
}
