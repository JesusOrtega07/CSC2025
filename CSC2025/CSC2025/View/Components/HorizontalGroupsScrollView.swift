//
//  HorizontalGroupsScrollView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import SwiftUI

enum GroupLayoutStyle {
    case horizontalScroll
    case verticalScroll
}

struct HorizontalGroupsScrollView: View {
    let userGroups: [GroupModel]
    let onExploreGroups: () -> Void
    let layoutStyle: GroupLayoutStyle
    @EnvironmentObject var messageManager: MessageManager
    @EnvironmentObject var userManager: UserManager
    
    init(userGroups: [GroupModel], onExploreGroups: @escaping () -> Void, layoutStyle: GroupLayoutStyle = .horizontalScroll) {
        self.userGroups = userGroups
        self.onExploreGroups = onExploreGroups
        self.layoutStyle = layoutStyle
    }
    
    var body: some View {
        switch layoutStyle {
        case .horizontalScroll:
            horizontalScrollView
        case .verticalScroll:
            verticalScrollView
        }
    }
    
    private var horizontalScrollView: some View {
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

    private var verticalScrollView: some View {
            VStack(alignment: .leading, spacing: 12) {
                Text("Tus Grupos")
                    .font(.custom(FontUtility.semiBold.name, size: 20))
                    .foregroundColor(.black)
                    .padding(.horizontal, 16)
                
                if userGroups.isEmpty {
                    EmptyGroupsView()
                } else {
                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVStack(spacing: 8) {
                            ForEach(userGroups) { group in
                                NavigationLink(destination: ChatIndividualView(
                                    group: group,
                                    messageManager: messageManager,
                                    userManager: userManager       
                                )) {
                                    GroupCardViewH(group: group)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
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

struct GroupCardViewH: View {
    let group: GroupModel
    
    var body: some View {
        HStack(spacing: 12) {
            GroupProfilePicture(members: group.members, size: 50)
                .glassEffect(.regular.tint(.verdeMexicano.opacity(0.2)))
            
            Text(group.name)
                .font(.custom(FontUtility.medium.name, size: 16))
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
                .lineLimit(2)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.gray)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white)
        .cornerRadius(12)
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
                
                Text("Agregar")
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

struct EmptyGroupsView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.3")
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text("No perteneces a ningún grupo aún")
                .font(.custom(FontUtility.medium.name, size: 16))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
            
            Text("Únete a grupos para empezar a chatear")
                .font(.custom(FontUtility.regular.name, size: 14))
                .foregroundColor(.gray.opacity(0.8))
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity)
    }
}
