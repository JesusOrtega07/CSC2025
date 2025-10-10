//
//  CustomTabView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import SwiftUI

struct CustomTabView: View {
    @State private var selectedTab: Tab = .inicio
    @Namespace private var animation
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Group {
                    switch selectedTab {
                    case .inicio:
                        ViewPrincipal()
                            .environmentObject(languageManager)
                    case .explorar:
                        ExplorarView()
                    case .grupos:
                        ExplorarView()
                    case .partidos:
                        ExplorarView()
                    case .perfil:
                        ExplorarView()
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
                
                VStack {
                    Spacer()
                    CustomTabBarView(
                        selectedTab: $selectedTab,
                        animation: animation
                    )
                }
                .position(x: geo.size.width * 0.5, y: geo.size.height * 0.53)
            }
        }
    }
}

#Preview {
    CustomTabView()
        .environmentObject(LanguageManager())
}
