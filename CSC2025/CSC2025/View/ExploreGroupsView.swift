//
//  ExploreGroupsView.swift
//  CSC2025
//

import SwiftUI

struct ExploreGroupsView: View {
    @ObservedObject var groupManager: GroupManager
    @ObservedObject var userManager: UserManager
    @ObservedObject var messageManager: MessageManager 
    @Environment(\.dismiss) private var dismiss
    @State private var selectedGroup: GroupModel?
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    var availableGroups: [GroupModel] {
        guard let currentUser = userManager.currentUser else { return [] }
        return groupManager.groups.filter { group in
            !group.members.contains { $0.id == currentUser.id }
        }
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                VStack {
                    if availableGroups.isEmpty {
                        VStack(spacing: 20) {
                            Image(systemName: "person.3")
                                .font(.system(size: 60))
                                .foregroundColor(.gray)
                                .accessibilityHidden(true)
                            
                            Text("No hay grupos disponibles")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .accessibilityAddTraits(.isHeader)
                                .accessibilityFocused($isScreenFocused)
                            
                            Text("Todos los grupos están llenos o ya eres miembro")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel("No hay grupos disponibles. Todos los grupos están llenos o ya eres miembro")
                    } else {
                        ZStack {
                            VStack {
                                Text("Descubre nuevos grupos")
                                    .font(.custom(FontUtility.bold.name, size: 25))
                                    .padding(.trailing,20)
                                    .padding(.top,20)
                                    .accessibilityAddTraits(.isHeader)
                                    .accessibilityLabel("Descubre nuevos grupos")
                                    .accessibilityFocused($isScreenFocused)
                                
                                ScrollView(.vertical, showsIndicators: false) {
                                    LazyVStack(spacing: 16) {
                                        ForEach(availableGroups) { group in
                                            GroupExploreCard(
                                                group: group,
                                                onView: {
                                                    selectedGroup = group
                                                },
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
                                .accessibilityLabel("Lista de grupos disponibles")
                                .accessibilityHint("Desliza verticalmente para explorar grupos")
                            }
                            
                            CustomButton(action: {
                                print("ola")
                            }, style: .imageWithText(imageName: "mas", text: "Crear Club", fontColor: .white, isSelected: false, fontName: FontUtility.medium.name, fontSize: 20, width: 30, height: 40))
                            .padding(.horizontal)
                            .glassEffect()
                            .glassEffect(.regular.tint(.moradoMexicano).interactive())
                            .glassEffect(in: .rect(cornerRadius: 16.0))
                            .position(x: geo.size.width * 0.72, y: geo.size.height * 0.92)
                        }
                    }
                }.padding(.top,50)
                CustomButton(action: {
                    dismiss()
                }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.04)
                
            }
        }
        .sheet(item: $selectedGroup) { group in
            DetalleClub(group: group)
                .onAppear {
                    guard !hasAnnounced else { return }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                        isScreenFocused = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                            let mensaje = availableGroups.isEmpty
                            ? "No hay grupos disponibles en este momento"
                            : "Pantalla de exploración de grupos. Descubre y únete a grupos nuevos. Hay \(availableGroups.count) grupos disponibles"
                            UIAccessibility.post(
                                notification: .announcement,
                                argument: mensaje
                            )
                            hasAnnounced = true
                        }
                    }
                }
        }
    }
    
    struct GroupExploreCard: View {
        let group: GroupModel
        let onView: () -> Void
        let onJoin: () -> Void
        
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 12) {
                    GroupProfilePicture(members: group.members, size: 60)
                        .accessibilityLabel("Foto de perfil del grupo \(group.name)")
                        .accessibilityAddTraits(.isImage)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(group.name)
                            .font(.custom(FontUtility.semiBold.name, size: 18))
                            .foregroundColor(.black)
                            .lineLimit(2)
                            .accessibilityAddTraits(.isHeader)
                        
                        HStack(spacing: 8) {
                            HStack(spacing: 4) {
                                Image(group.language.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 16, height: 12)
                                    .accessibilityHidden(true)
                                Text(group.language.displayName)
                                    .font(.caption2)
                                    .foregroundColor(.black)
                            }
                            .accessibilityElement(children: .combine)
                            .accessibilityLabel("Idioma: \(group.language.displayName)")
                            
                            HStack(spacing: 4) {
                                Image(group.nationality.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 16, height: 12)
                                    .accessibilityHidden(true)
                                Text(group.nationality.displayName)
                                    .font(.caption2)
                                    .foregroundColor(.black)
                            }
                            .accessibilityElement(children: .combine)
                            .accessibilityLabel("Nacionalidad: \(group.nationality.displayName)")
                        }
                        
                        Text("\(group.memberCount) miembros")
                            .font(.caption)
                            .foregroundColor(.black)
                            .accessibilityLabel("\(group.memberCount) miembros en el grupo")
                    }
                    
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    Button(action: onView) {
                        HStack(spacing: 6) {
                            Image(systemName: "eye.fill")
                                .font(.system(size: 14, weight: .medium))
                                .accessibilityHidden(true)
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
                                .accessibilityHidden(true)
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
                    .accessibilityLabel("Unirse al grupo \(group.name)")
                    .accessibilityHint("Te conviertes en miembro de este grupo")
                    .accessibilityAddTraits(.isButton)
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
            .accessibilityElement(children: .contain)
        }
    }
}
#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let messageManager = MessageManager(userManager: userManager)
    let _ = userManager.login(email: "ana@matchup.com", password: "password123")
    return ExploreGroupsView(
        groupManager: groupManager,
        userManager: userManager,
        messageManager: messageManager
    )
}
