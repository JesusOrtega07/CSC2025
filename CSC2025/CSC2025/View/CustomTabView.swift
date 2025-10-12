//
//  CustomTabView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import SwiftUI

struct CustomTabView: View {
    @StateObject private var viewModel = ViewPrincipalViewModel() 
    @Namespace private var animation
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Group {
                    switch viewModel.selectedTab {
                    case .inicio:
                        ViewPrincipal()
                            .environmentObject(languageManager)
                    case .explorar:
                        ExplorarView()
                    case .grupos:
                        ExplorarView()
                    case .partidos:
                        PartidosView()
                    case .perfil:
                        ExplorarView()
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
        .environmentObject(LanguageManager())
}
