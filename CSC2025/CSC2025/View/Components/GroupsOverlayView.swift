//
//  GroupsOverlayView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//
import SwiftUI

struct GroupsOverlayView: View {
    let groups: [GroupModel]
    let userLocation: (lat: Double, lon: Double)
    let groupManager: GroupManager
    let auraSize: CGFloat
    let filterChanged: Bool
    
    @State private var visibleGroups: [GroupModel] = []
    
    var body: some View {
        ZStack {
            ForEach(Array(visibleGroups.enumerated()), id: \.element.id) { index, group in
                GroupOverlayItem(
                    group: group,
                    index: index,
                    totalGroups: visibleGroups.count,
                    auraSize: auraSize
                )
                .scaleEffect(visibleGroups.contains(where: { $0.id == group.id }) ? 1.0 : 0.1)
                .opacity(visibleGroups.contains(where: { $0.id == group.id }) ? 1.0 : 0.0)
                .animation(
                    .spring(response: 0.6, dampingFraction: 0.7)
                        .delay(Double(index) * 0.3),
                    value: visibleGroups
                )
            }
        }
        .onAppear {
            startGroupReveal()
        }
        .onChange(of: groups) {
            visibleGroups = []
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                startGroupReveal()
            }
        }
        .onChange(of: filterChanged) {
            visibleGroups = []
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                startGroupReveal()
            }
        }
    }
    
    private func startGroupReveal() {
        for index in 0..<groups.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index) * 0.5) {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                    if index < groups.count {
                        visibleGroups.append(groups[index])
                    }
                }
            }
        }
    }
}

struct GroupOverlayItem: View {
    let group: GroupModel
    let index: Int
    let totalGroups: Int
    let auraSize: CGFloat
    
    @State private var isPulsing = false
    
    private var angle: Double {
        Double(index) * (2 * .pi / Double(max(totalGroups, 1)))
    }
    
    private var radius: Double {
        Double(auraSize) * 0.7 // Radio más grande para que estén fuera del aura
    }
    
    private var xOffset: Double {
        radius * cos(angle)
    }
    
    private var yOffset: Double {
        radius * sin(angle)
    }
    
    var body: some View {
        VStack(spacing: 4) {
            GroupProfilePicture(
                members: group.members,
                size: 50,
                maxVisibleMembers: 3
            )
            .overlay(
                Circle()
                    .stroke(Color.white, lineWidth: 2)
            )
            .overlay(
                Circle()
                    .stroke(Color.green, lineWidth: 2)
                    .scaleEffect(isPulsing ? 1.2 : 0.8)
                    .opacity(isPulsing ? 0 : 0.6)
                    .animation(
                        Animation.easeInOut(duration: 1.5)
                            .repeatForever(autoreverses: false)
                            .delay(Double(index) * 0.2),
                        value: isPulsing
                    )
            )
            
            Text(group.name)
                .font(.custom(FontUtility.medium.name, size: 10))
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .frame(width: 70)
                .lineLimit(2)
                .padding(.horizontal, 4)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.white.opacity(0.9))
                        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                )
        }
        .offset(x: xOffset, y: yOffset)
        .onAppear {
            isPulsing = true
        }
    }
}
