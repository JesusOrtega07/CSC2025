//
//  DetalleClub.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//

import SwiftUI

struct DetalleClub: View {
    let group: GroupModel
    @Environment(\.dismiss) private var dismiss
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.locale = Locale(identifier: "es_MX")
        return formatter.string(from: group.creationDate)
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.3)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Circle()
                        .overlay(
                            GroupProfilePicture(members: group.members, size: 150)
                        )
                        .foregroundColor(.blue.opacity(0.5))
                        .frame(width: 250, height: 155)
                    
                    Text(group.name.uppercased())
                        .font(.custom(FontUtility.semiBold.name, size: 27))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    HStack {
                        Text("Creado por:")
                        Text(group.creator.name)
                    }
                    .font(.custom(FontUtility.medium.name, size: 20))
                    
                    HStack(spacing: 30) {
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundColor(.verdeMexicano)
                            Text(formattedDate)
                        }
                        
                        HStack {
                            Image(systemName: "person.3")
                                .foregroundColor(.verdeMexicano)
                            Text("\(group.memberCount) miembros")
                        }
                    }
                    .font(.custom(FontUtility.medium.name, size: 16))
                    
                    VStack(spacing: 12) {
                        HStack(spacing: 20) {
                            VStack(spacing: 8) {
                                Image(group.nationality.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 30)
                                    .cornerRadius(4)
                                Text(group.nationality.displayName)
                                    .font(.custom(FontUtility.medium.name, size: 14))
                                    .foregroundColor(.black)
                            }
                            
                            VStack(spacing: 8) {
                                Image(group.language.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 30)
                                    .cornerRadius(4)
                                Text(group.language.displayName)
                                    .font(.custom(FontUtility.medium.name, size: 14))
                                    .foregroundColor(.black)
                            }
                        }
                    }
                    .padding(.horizontal)
                
                    if !group.description.isEmpty {
                        Rectangle()
                            .overlay(
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Descripción:")
                                        .font(.custom(FontUtility.semiBold.name, size: 18))
                                        .foregroundColor(.black)
                                    
                                    Text(group.description)
                                        .font(.custom(FontUtility.regular.name, size: 15))
                                        .foregroundColor(.black.opacity(0.8))
                                        .multilineTextAlignment(.leading)
                                        .lineSpacing(4)
                                }
                                .padding(10)
                            )
                            .frame(width: 390, height: 140)
                            .foregroundColor(Color.white)
                            .cornerRadius(30)
                    }
                    
                    if !group.comments.isEmpty {
                        Rectangle()
                            .overlay(
                                VStack(alignment: .leading, spacing: 15) {
                                    Text("Comentarios:")
                                        .font(.custom(FontUtility.semiBold.name, size: 18))
                                        .foregroundColor(.black)
                                        .padding(.bottom, 5)
                                    
                                    ScrollView {
                                        VStack(alignment: .leading, spacing: 16) {
                                            ForEach(group.comments) { comment in
                                                HStack(alignment: .top, spacing: 12) {
                                                    // Foto del usuario
                                                    Image(comment.user.profileIconName)
                                                        .resizable()
                                                        .scaledToFill()
                                                        .frame(width: 40, height: 40)
                                                        .clipShape(Circle())
                                                        .overlay(
                                                            Circle()
                                                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                                        )
                                                    
                                                    VStack(alignment: .leading, spacing: 4) {
                                                        HStack {
                                                            Text(comment.user.name)
                                                                .font(.custom(FontUtility.semiBold.name, size: 16))
                                                                .foregroundColor(.black)
                                                            Spacer()
                                                            Text(comment.timestamp, style: .time)
                                                                .font(.custom(FontUtility.regular.name, size: 12))
                                                                .foregroundColor(.gray)
                                                        }
                                                        
                                                        Text(comment.text)
                                                            .font(.custom(FontUtility.regular.name, size: 14))
                                                            .foregroundColor(.black.opacity(0.8))
                                                            .multilineTextAlignment(.leading)
                                                            .lineSpacing(2)
                                                    }
                                                }
                                                .padding(.horizontal, 8)
                                                
                                                if comment.id != group.comments.last?.id {
                                                    Divider()
                                                        .background(Color.gray.opacity(0.3))
                                                        .padding(.leading, 52)                                                }
                                            }
                                        }
                                    }
                                }
                                .padding(20)
                            )
                            .frame(width: 390, height: 230)
                            .foregroundColor(Color.white)
                            .cornerRadius(30)
                    }
                    Rectangle()
                        .overlay(
                            HStack {
                                Text("Escribe un comentario")
                                    .font(.custom(FontUtility.regular.name, size: 14))
                                    .foregroundColor(.gray)
                                Spacer()
                            }
                            .padding(.horizontal, 20)
                        )
                        .frame(width: 390, height: 50)
                        .foregroundColor(Color.white)
                        .cornerRadius(25)
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    Spacer()
                }
                .padding(.top, 20)
            }
        }
    }
}

#Preview {
    let sampleUser = User(
        name: "Charlotte Evans",
        profileIconName: "user4",
        email: "charlotte@example.com",
        password: "password",
        hasDisability: false,
        nationality: .american,
        disabilities: [],
        language: .english
    )

    let sampleMembers = [
        User(
            name: "Enrique Caballero",
            profileIconName: "user2", // Foto de perfil para Enrique
            email: "enrique@example.com",
            password: "password",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish
        ),
        User(
            name: "María",
            profileIconName: "user3", // Foto de perfil para María
            email: "maria@example.com",
            password: "password",
            hasDisability: false,
            nationality: .mexican,
            disabilities: [],
            language: .spanish
        )
    ]
    
    let sampleComments = [
        Comment(
            user: sampleMembers[0],
            text: "Es un club muy amable",
            timestamp: Date().addingTimeInterval(-3600)
        ),
        Comment(
            user: sampleMembers[1],
            text: "Club muy divertido",
            timestamp: Date().addingTimeInterval(-7200)
        ),
        Comment(
            user: sampleUser,
            text: "¡Gracias a todos por unirse al grupo! Estoy emocionada de compartir esta experiencia con ustedes.",
            timestamp: Date().addingTimeInterval(-10800)
        )
    ]
    
    // Crear grupo de ejemplo basado en la imagen
    let sampleGroup = GroupModel(
        name: "Three Lions Squad",
        creator: sampleUser,
        creationDate: Date(),
        members: sampleMembers,
        description: "Grupo de hinchas ingleses que viajan por EE.UU. siguiendo la selección inglesa. Intercambio de info, tips y eventos.",
        comments: sampleComments,
        language: .english,
        nationality: .american,
        groupIconName: "group1",
        coordenadas: (lat: 19.4326, lon: -99.1332)
    )
    
    return DetalleClub(group: sampleGroup)
}
