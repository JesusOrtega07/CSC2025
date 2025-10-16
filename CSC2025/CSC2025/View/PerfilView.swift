//
//  PerfilView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//

import SwiftUI

struct PerfilView: View {
    @EnvironmentObject var userManager: UserManager
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            GeometryReader { geo in
                ZStack {
                    Color.moradoMexicano.opacity(0.1)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 20) {
                        VStack(spacing: 15) {
                            CustomUserProfile(
                                style: .circleAvatar(
                                    imageName: userManager.currentUser?.profileIconName ?? "userDefault",
                                    circleColor: .verdeMexicano.opacity(0.4),
                                    size: geo.size.width * 0.35
                                )
                            )
                            
                            VStack(spacing: 8) {
                                Text(userManager.currentUser?.name ?? "Usuario")
                                    .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.06))
                                    .foregroundColor(.black)
                                    .multilineTextAlignment(.center)
                                
                                Text(userManager.currentUser?.email ?? "correo@ejemplo.com")
                                    .font(.custom(FontUtility.regular.name, size: geo.size.width * 0.035))
                                    .foregroundColor(.gray)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(.horizontal, 20)
                        }
                        .padding(.top, geo.size.height * 0.05)

                        VStack(spacing: 12) {
                            NavigationLink(destination: PerfilConfiguration()) {
                                BotonPerfil(
                                    image: "gearshape",
                                    text: "Configuración"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: PerfilConfiguration()) {
                                BotonPerfil(
                                    image: "person.fill",
                                    text: "Cuenta"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: PerfilConfiguration()) {
                                BotonPerfil(
                                    image: "lock",
                                    text: "Privacidad y seguridad"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            NavigationLink(destination: PerfilConfiguration()) {
                                BotonPerfil(
                                    image: "exclamationmark.message.fill",
                                    text: "Información"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            Button(action: {
                                print("Cerrar sesión presionado")
                               
                            }) {
                                BotonPerfil(
                                    image: "arrow.uturn.backward",
                                    text: "Cerrar Sesión"
                                )
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .padding(.horizontal, 20)
                        
                        Spacer()
                    }
                    .frame(width: geo.size.width)
                }
            }
        }
    }
}

#Preview {
    PerfilView()
        .environmentObject(UserManager())
}
