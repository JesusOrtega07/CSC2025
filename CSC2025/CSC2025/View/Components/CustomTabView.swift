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

            HStack(spacing: 30) {
                ForEach(Tab.allCases, id: \.self) { tab in
                    Button(action: {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            selectedTab = tab
                        }
                    }) {
                        VStack(spacing: 4) {
                            ZStack {
                                if selectedTab == tab {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: [.verdeMexicano.opacity(0.8), .verdeMexicano.opacity(0.5)],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 44, height: 44)
                                        .shadow(color: .verdeMexicano.opacity(0.7), radius: 8, x: 0, y: 4)
                                        .overlay(
                                            Circle()
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [.white.opacity(0.5), .clear],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 1
                                                )
                                                .blur(radius: 0.5)
                                        )
                                        .matchedGeometryEffect(id: "selectedBG", in: animation)
                                        .transition(.scale.combined(with: .opacity))
                                }

                                Image(systemName: tab.iconName)
                                    .font(.system(size: 22))
                                    .foregroundColor(selectedTab == tab ? .white : .verdeMexicano.opacity(0.7))
                                    .scaleEffect(selectedTab == tab ? 1.25 : 1.0)
                                    .shadow(color: selectedTab == tab ? .white.opacity(0.5) : .clear, radius: 8)
                                    .animation(.easeInOut(duration: 0.25), value: selectedTab)
                                    .overlay(
                                        LinearGradient(
                                            gradient: Gradient(colors: [.white.opacity(0.4), .clear, .white.opacity(0.2)]),
                                            startPoint: selectedTab == tab ? .leading : .trailing,
                                            endPoint: selectedTab == tab ? .trailing : .leading
                                        )
                                        .blendMode(.overlay)
                                        .opacity(selectedTab == tab ? 0.6 : 0)
                                        .animation(.easeInOut(duration: 0.8), value: selectedTab)
                                    )
                            }

                            Text(tab.rawValue)
                                .font(.caption2)
                                .fontWeight(selectedTab == tab ? .bold : .regular)
                                .foregroundColor(selectedTab == tab ? .white : .verdeMexicano.opacity(0.9))
                                .transition(.opacity)
                        }
                        .padding(.top, 2)
                    }
                }
            }
            .padding(.horizontal, 15)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 30)
                    .fill(Color.white.opacity(0.08))
                    .glassEffect(.regular.tint(.verdeMexicano.opacity(0.1)).interactive())
                    .shadow(color: .verdeMexicano.opacity(0.25), radius: 10, x: 0, y: 6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 30)
                            .stroke(Color.white.opacity(0.25), lineWidth: 0.4)
                    )
            )
            .padding(.horizontal, 16)
            .padding(.bottom, 18)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    
        CustomTabView()
}
