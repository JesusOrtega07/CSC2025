//
//  CustomTabBarView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//
import SwiftUI

struct CustomTabBarView: View {
    @Binding var selectedTab: Tab
    var animation: Namespace.ID
    
    var body: some View {
        HStack(spacing: 23) {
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
        .padding(.horizontal, 30)
        .padding(.vertical, 5)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white.opacity(0.08))
                .glassEffect(.regular.tint(.verdeMexicano.opacity(0.1)).interactive())
                .shadow(color: .verdeMexicano.opacity(0.25), radius: 10, x: 0, y: 6)
        )
        .padding(.horizontal, 18)
    }
}
