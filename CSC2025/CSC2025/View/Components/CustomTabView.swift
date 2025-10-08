//
//  CustomTabView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import SwiftUI

struct CustomTabView: View {
    @State private var selectedTab: Tab = .inicio

    enum Tab: String, CaseIterable {
        case inicio = "Inicio"
        case explorar = "Explorar"
        case grupos = "Grupos"
        case partidos = "Partidos"
        case perfil = "Perfil"

        var iconName: String {
            switch self {
            case .inicio: return "house.fill"
            case .explorar: return "mappin.and.ellipse.circle.fill"
            case .grupos: return "person.3.fill"
            case .partidos: return "soccerball"
            case .perfil: return "person.crop.circle"
            }
        }
    }

    var body: some View {
        VStack {
            Spacer()
            
            HStack(spacing: 39) {
                ForEach(Tab.allCases, id: \.self) { tab in
                    Button(action: {
                        withAnimation(.spring()) {
                            selectedTab = tab
                        }
                    }) {
                        VStack(spacing: 2) {
                            Image(systemName: tab.iconName)
                                .font(.system(size: 22))
                                .foregroundColor(selectedTab == tab ? .white : .green.opacity(0.6))
                                .background(
                                    Circle()
                                        .fill(selectedTab == tab ? Color.green : Color.clear)
                                        .frame(width: 38, height: 38)
                                        .shadow(color: selectedTab == tab ? .green.opacity(0.4) : .clear, radius: 4, x: 0, y: 3)
                                )

                            Text(tab.rawValue)
                                .font(.caption2)
                                .fontWeight(selectedTab == tab ? .bold : .regular)
                                .foregroundColor(selectedTab == tab ? .white : .green.opacity(0.7))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                    }
                }
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 8)
            .glassEffect(.regular.tint(.verdeMexicano.opacity(0.1)).interactive())
            .padding(.horizontal, 16)
            .padding(.bottom, 18)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    ZStack {
        CustomTabView()
    }
}
