//
//  HorizontalGroupsScrollView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.

import SwiftUI

struct HorizontalGroupsScrollView: View {
    let userGroups: [GroupModel]
    let onExploreGroups: () -> Void
    
    var body: some View {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: -40) {
                    ForEach(userGroups) { group in
                        GroupCardView(group: group)
                    }
                    
                    ExploreGroupsButton(onTap: onExploreGroups)
                }
                .padding(.horizontal, 5)
            }
    }
}

struct GroupCardView: View {
    let group: GroupModel
    
    var body: some View {
        VStack(spacing: 10) {
            GroupProfilePicture(members: group.members, size: 80)
                .glassEffect()
            
            Text(group.name)
                .font(.custom(FontUtility.medium.name, size: 12))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .frame(width: 100)
                .lineLimit(2)
                .glassEffect()
            
        }
        .padding(15)
        .frame(width: 160)
    }
}

struct ExploreGroupsButton: View {
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: "plus")
                        .font(.system(size: 30, weight: .medium))
                        .foregroundColor(.white)
                }
                
                Text("Explorar")
                    .font(.custom(FontUtility.medium.name, size: 16))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                Text(" ")
                    .font(.custom(FontUtility.regular.name, size: 12))
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding(15)
            .frame(width: 130)
        }
    }
}
