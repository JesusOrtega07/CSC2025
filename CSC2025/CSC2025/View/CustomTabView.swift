//
//  CustomTabView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
//
//  CustomTabView.swift
//  CSC2025
//

import SwiftUI

struct CustomTabView: View {
    @StateObject private var viewModel = ViewPrincipalViewModel()
    @Namespace private var animation
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var userManager: UserManager
    private var groupManager: GroupManager {
        GroupManager(userManager: userManager)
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
                    case .explorar:
                        ExplorarView(modoMapaInicial: viewModel.mapaModoInicial)
                            .environmentObject(userManager)
                    case .grupos:
                        ClubesView(
                            userManager: userManager,
                            groupManager: groupManager
                        )
                        .environmentObject(userManager)
                    case .partidos:
                        PartidosView()
                            .environmentObject(userManager)
                    case .perfil:
                        ExplorarView(modoMapaInicial: .both)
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
    }
}

#Preview {
    CustomTabView()
        .environmentObject(UserManager())
        .environmentObject(LanguageManager())
}
