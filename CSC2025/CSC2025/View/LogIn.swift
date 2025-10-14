//
//  LogIn.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

struct LogIn: View {
    @StateObject private var viewModel = LogInViewModel()
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var groupManager: GroupManager
    

    var body: some View {
        NavigationStack {
            if viewModel.isLoggedIn {
                CustomTabView()
                    .environmentObject(userManager)
                    .environmentObject(LanguageManager())
                    .environmentObject(groupManager)
                    .transition(.move(edge: .trailing))
            } else {
                BackgroundView(imageName: "fondoMex") { geo in
                    ZStack {
                        Rectangle()
                            .overlay(
                                VStack(spacing: geo.size.height * 0.024) {
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["login_title"] ?? "Registro en MatchÜp")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.055))
                                        .foregroundColor(.black)
                                        .bold()
                                    
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.025))
                                        .foregroundColor(.black)
                                        .bold()
                                        .padding(.bottom, geo.size.width * 0.05)

                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(width: geo.size.width * 0.8, alignment: .leading)

                                    CustomTextField(
                                        placeholder: "ejemplo@gmail.com",
                                        text: $viewModel.email,
                                        type: .normal,
                                        backgroundColor: .white,
                                        foregroundColor: .black,
                                        tittleColor: .black,
                                        cornerRadius: geo.size.width * 0.025,
                                        height: geo.size.height * 0.065,
                                        width: .infinity
                                    )
                                    .padding(.horizontal)
                                    .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)

                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["password"] ?? "Contraseña")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(width: geo.size.width * 0.8, alignment: .leading)

                                    CustomTextField(
                                        placeholder: "********",
                                        text: $viewModel.password,
                                        type: .secure,
                                        backgroundColor: .white,
                                        foregroundColor: .black,
                                        tittleColor: .black,
                                        cornerRadius: geo.size.width * 0.025,
                                        height: geo.size.height * 0.065,
                                        width: .infinity
                                    )
                                    .padding(.horizontal)
                                    .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)
                                    .padding(.bottom, geo.size.width * 0.03)
                                    
                                    CustomButton(
                                        action: {
                                            viewModel.login(userManager: userManager)
                                        },
                                        style: .standard(
                                            fontColor: .white,
                                            backgroundColor: .verdeMexicano,
                                            buttonName: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["login"] ?? "Iniciar Sesión",
                                            fontName: FontUtility.rammetto.name,
                                            fontSize: geo.size.width * 0.04,
                                            width: geo.size.width * 0.45,
                                            height: geo.size.height * 0.06
                                        )
                                    )

                                    HStack(spacing: geo.size.width * 0.01) {
                                        Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["no_account"] ?? "¿No tienes una cuenta?")
                                            .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.030))
                                            .foregroundColor(.black)

                                        NavigationLink(destination: Register()) {
                                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["join"] ?? "ÚNETE")
                                                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.030))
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
                            style: .horizontal(
                                imageName: "mascotaMex",
                                title: "MatchÜp",
                                imageWidth: geo.size.width * 0.5,
                                imageHeight: geo.size.height * 0.34,
                                fontSize: geo.size.width * 0.085,
                                spacing: geo.size.height * -0.08,
                                titleColor: .white,
                                shadowEnabled: true,
                                animationEnabled: true
                            )
                        ).position(x: geo.size.width * 0.42, y: geo.size.height * 0.17)
                    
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
                .alert("Error", isPresented: $viewModel.showError) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text(viewModel.errorMessage)
                }
            }
        }
    }
}

#Preview {
    LogIn()
        .environmentObject(UserManager())
        .environmentObject(LanguageManager())
        .environmentObject(GroupManager(userManager: UserManager()))
}
