//
//  GroupJoinRequestView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 16/10/25.
//
import SwiftUI

struct GroupJoinRequestView: View {
    @Environment(\.dismiss) private var dismiss
    let group: GroupModel
    let requestingUser: User
    
    var body: some View {
        ZStack {
            Color.clear
            VStack(spacing: 0) {
                // Header con gradiente mexicano
                VStack(spacing: 12) {
                    Image(systemName: "person.badge.plus")
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                        .accessibilityHidden(true)
                    
                    Text("Solicitud de Unión")
                        .font(.custom(FontUtility.bold.name, size: 26))
                        .foregroundColor(.white)
                        .accessibilityAddTraits(.isHeader)
                    
                    Text("\(requestingUser.name) quiere unirse a tu grupo")
                        .font(.custom(FontUtility.regular.name, size: 16))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
                .background(.verdeMexicano.opacity(0.5)
                )
                
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 16) {
                            Text("Información del Usuario")
                                .font(.custom(FontUtility.semiBold.name, size: 18))
                                .foregroundColor(.moradoMexicano)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            HStack(spacing: 16) {
                                ZStack {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [.verdeMexicano.opacity(0.3), .moradoMexicano.opacity(0.3)]),
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 70, height: 70)
                                    
                                    Image("user17")
                                        .resizable()
                                        .frame(width: 50, height: 50)
                                        .font(.system(size: 30))
                                        .foregroundColor(.moradoMexicano)
                                }
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(requestingUser.name)
                                        .font(.custom(FontUtility.semiBold.name, size: 18))
                                        .foregroundColor(.primary)
                                    
                                    HStack {
                                        Image(systemName: "envelope.fill")
                                            .font(.system(size: 12))
                                            .foregroundColor(.verdeMexicano)
                                        Text(requestingUser.email)
                                            .font(.custom(FontUtility.regular.name, size: 14))
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    HStack {
                                        Image(systemName: "globe.americas.fill")
                                            .font(.system(size: 12))
                                            .foregroundColor(.verdeMexicano)
                                        Text("\(requestingUser.nationality) • \(requestingUser.language)")
                                            .font(.custom(FontUtility.regular.name, size: 12))
                                            .foregroundColor(.secondary)
                                    }
                                }
                                
                                Spacer()
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                        VStack(spacing: 16) {
                            Text("Grupo Solicitado")
                                .font(.custom(FontUtility.semiBold.name, size: 18))
                                .foregroundColor(.moradoMexicano)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            HStack(spacing: 16) {
                                ZStack {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [.verdeMexicano.opacity(0.3), .moradoMexicano.opacity(0.3)]),
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 60, height: 60)
                                    
                                    Image(systemName: "person.2.fill")
                                        .font(.system(size: 24))
                                        .foregroundColor(.verdeMexicano)
                                }
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(group.name)
                                        .font(.custom(FontUtility.semiBold.name, size: 16))
                                        .foregroundColor(.primary)
                                    
                                    HStack {
                                        Image(systemName: "person.3.fill")
                                            .font(.system(size: 12))
                                            .foregroundColor(.moradoMexicano)
                                        Text("\(group.members.count) miembros")
                                            .font(.custom(FontUtility.regular.name, size: 14))
                                            .foregroundColor(.secondary)
                                    }
                                    
                                    HStack {
                                        Image(systemName: "calendar")
                                            .font(.system(size: 12))
                                            .foregroundColor(.moradoMexicano)
                                        Text("Creado \(group.creationDate, style: .relative)")
                                            .font(.custom(FontUtility.regular.name, size: 12))
                                            .foregroundColor(.secondary)
                                    }
                                }
                                
                                Spacer()
                            }
                            
                            if !group.description.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Descripción:")
                                        .font(.custom(FontUtility.semiBold.name, size: 14))
                                        .foregroundColor(.moradoMexicano)
                                    
                                    Text(group.description)
                                        .font(.custom(FontUtility.regular.name, size: 14))
                                        .foregroundColor(.secondary)
                                        .lineSpacing(4)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(12)
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    }
                    .padding(20)
                }
                
                Button(action: {
                    dismiss()
                }) {
                    HStack {
                        Text("Aceptar Solicitud")
                            .font(.custom(FontUtility.semiBold.name, size: 18))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        .verdeMexicano.opacity(0.5)
                    )
                    .cornerRadius(12)
                    .shadow(color: .moradoMexicano.opacity(0.3), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
                .accessibilityLabel("Cerrar solicitud")
                .accessibilityHint("Cierra la ventana de solicitud")
            }
            .frame(width: min(UIScreen.main.bounds.width - 40, 400), height: 600)
            .background(Color(.systemGroupedBackground))
            .cornerRadius(24)
            .shadow(color: .black.opacity(0.3), radius: 25, x: 0, y: 10)
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                let announcement = "Solicitud de unión. \(requestingUser.name) quiere unirse a tu grupo \(group.name). Revisa la información y toca cerrar para continuar."
                UIAccessibility.post(notification: .announcement, argument: announcement)
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Solicitud de unión al grupo")
    }
}
