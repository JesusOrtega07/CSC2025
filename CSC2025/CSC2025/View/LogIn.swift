//
//  LogIn.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

struct LogIn: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoggedIn = false
    @EnvironmentObject var languageManager: LanguageManager

    var body: some View {
        NavigationStack {
            if isLoggedIn {
                ViewPrincipal()
                    .environmentObject(languageManager)
                    .transition(.move(edge: .trailing))
            } else {
                BackgroundView(imageName: "fondoMex") { geo in
                    ZStack {
                        Rectangle()
                            .overlay(
                                VStack(spacing: geo.size.height * 0.02) {
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["login_title"] ?? "Registro en MatchÜp")
                                        .font(.custom("Rammetto One", size: geo.size.width * 0.055))
                                        .foregroundColor(.black)
                                        .bold()
                                    
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                        .font(.custom("Rammetto One", size: geo.size.width * 0.025))
                                        .foregroundColor(.black)
                                        .bold()
                                        .padding(.bottom, geo.size.width * 0.05)

                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                        .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(width: geo.size.width * 0.8, alignment: .leading)

                                    CustomTextField(
                                        placeholder: "ejemplo@gmail.com",
                                        text: $email,
                                        type: .normal,
                                        backgroundColor: .white,
                                        foregroundColor: .black,
                                        tittleColor: .black,
                                        cornerRadius: geo.size.width * 0.025,
                                        height: geo.size.height * 0.055
                                    )
                                    .padding(.horizontal)
                                    .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)

                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["password"] ?? "Contraseña")
                                        .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(width: geo.size.width * 0.8, alignment: .leading)

                                    CustomTextField(
                                        placeholder: "********",
                                        text: $password,
                                        type: .secure,
                                        backgroundColor: .white,
                                        foregroundColor: .black,
                                        tittleColor: .black,
                                        cornerRadius: geo.size.width * 0.025,
                                        height: geo.size.height * 0.055
                                    )
                                    .padding(.horizontal)
                                    .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)
                                    .padding(.bottom, geo.size.width * 0.05)

                                    CustomButton(
                                        action: {
                                            print("Login con email: \(email), password: \(password)")
                                            withAnimation(.easeInOut) {
                                                isLoggedIn = true
                                            }
                                        },
                                        style: .standard(
                                            fontColor: .white,
                                            backgroundColor: .verdeMexicano,
                                            buttonName: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["login"] ?? "Iniciar Sesión",
                                            fontName: "Rammetto One",
                                            fontSize: geo.size.width * 0.04,
                                            width: geo.size.width * 0.45,
                                            height: geo.size.height * 0.06
                                        )
                                    )

                                    HStack(spacing: geo.size.width * 0.01) {
                                        Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["no_account"] ?? "¿No tienes una cuenta?")
                                            .font(.custom("Rammetto One", size: geo.size.width * 0.030))
                                            .foregroundColor(.black)

                                        NavigationLink(destination: Register()) {
                                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["join"] ?? "UNETE")
                                                .font(.custom("Rammetto One", size: geo.size.width * 0.030))
                                                .foregroundColor(.moradoMexicano)
                                        }
                                    }
                                }
                            )
                            .foregroundColor(.white)
                            .frame(width: geo.size.width * 0.92, height: geo.size.height * 0.60)
                            .cornerRadius(geo.size.width * 0.07)
                            .position(x: geo.size.width / 2, y: geo.size.height * 0.55)

                        Logo(
                            imageName: "mascotaMex",
                            title: "MatchÜp",
                            imageWidth: geo.size.width * 0.5,
                            imageHeight: geo.size.height * 0.34,
                            fontSize: geo.size.width * 0.085,
                            spacing: geo.size.width * -0.18,
                            titleColor: .white,
                            shadowEnabled: true,
                            animationEnabled: true
                        )
                        .position(x: geo.size.width * 0.42, y: geo.size.height * 0.17)
                        
                        VStack {
                            HStack {
                                Spacer()
                                LanguagePicker(selectedLanguage: $languageManager.selectedIdioma)
                                    .padding(.trailing, geo.size.width * 0.23)
                                    .padding(.top, geo.size.height * 0)
                            }
                            Spacer()
                        }
                    }
                }
            }
        }
    }
}
#Preview {
    LogIn()
        .environmentObject(LanguageManager())
}
