//
//  ExploreGroupsView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import SwiftUI

struct ExploreGroupsView: View {
    @ObservedObject var groupManager: GroupManager
    @ObservedObject var userManager: UserManager
    @Environment(\.dismiss) private var dismiss
    
    var availableGroups: [GroupModel] {
        guard let currentUser = userManager.currentUser else { return [] }
        return groupManager.groups.filter { group in
            !group.members.contains { $0.id == currentUser.id }
        }
    }
    
    var body: some View {
            VStack {
                if availableGroups.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "person.3")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("No hay grupos disponibles")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        Text("Todos los grupos están llenos o ya eres miembro")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    Text("Descubre nuevos grupos")
                        .font(.custom(FontUtility.bold.name, size: 25))
                        .padding(.trailing,20)
                        .padding(.top,20)
                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVStack(spacing: 16) {
                            ForEach(availableGroups) { group in
                                GroupExploreCard(
                                    group: group,
                                    onJoin: {
                                        if let currentUser = userManager.currentUser {
                                            groupManager.joinGroup(group, user: currentUser)
                                            dismiss()
                                        }
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                    }
                }
            }

        }
}

struct GroupExploreCard: View {
    let group: GroupModel
    let onJoin: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                GroupProfilePicture(members: group.members, size: 60)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(group.name)
                        .font(.custom(FontUtility.semiBold.name, size: 18))
                        .foregroundColor(.black)
                        .lineLimit(2)
                    
                    HStack(spacing: 8) {
                        HStack(spacing: 4) {
                            Image(group.language.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 12)
                            Text(group.language.displayName)
                                .font(.caption2)
                                .foregroundColor(.black)
                        }
                        
                        HStack(spacing: 4) {
                            Image(group.nationality.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 16, height: 12)
                            Text(group.nationality.displayName)
                                .font(.caption2)
                                .foregroundColor(.black)
                        }
                    }
                    
                    Text("\(group.memberCount) miembros")
                        .font(.caption)
                        .foregroundColor(.black)
                }
                
                Spacer()
            }
            
            HStack {
                Spacer()
                Button(action: onJoin
                //vistadescripciontotal del grupo
                ) {
                    HStack(spacing: 6) {
                        Image(systemName: "eye.fill")
                            .font(.system(size: 14, weight: .medium))
                        Text("Ver")
                            .font(.custom(FontUtility.medium.name, size: 16))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color.moradoMexicano)
                    .cornerRadius(20)
                }
                .buttonStyle(PlainButtonStyle())
                Button(action: onJoin) {
                    HStack(spacing: 6) {
                        Image(systemName: "person.badge.plus")
                            .font(.system(size: 14, weight: .medium))
                        Text("Unirse al Grupo")
                            .font(.custom(FontUtility.medium.name, size: 16))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color.verdeMexicano)
                    .cornerRadius(20)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.moradoMexicano.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
        )
    }
}

#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let _ = userManager.login(email: "ana@matchup.com", password: "password123")
    return ExploreGroupsView(
        groupManager: groupManager,
        userManager: userManager
    )
}
