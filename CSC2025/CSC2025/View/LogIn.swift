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
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false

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
                                        .accessibilityAddTraits(.isHeader)
                                        .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["login_title"] ?? "Registro en MatchÜp")
                                    
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.025))
                                        .foregroundColor(.black)
                                        .bold()
                                        .padding(.bottom, geo.size.width * 0.05)
                                        .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")

                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(width: geo.size.width * 0.8, alignment: .leading)
                                        .accessibilityHidden(true)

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
                                    .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                    .accessibilityHint("Ingresa tu dirección de correo electrónico")

                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["password"] ?? "Contraseña")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(width: geo.size.width * 0.8, alignment: .leading)
                                        .accessibilityHidden(true)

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
                                    .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["password"] ?? "Contraseña")
                                    .accessibilityHint("Ingresa tu contraseña")
                                    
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
                                    .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["login"] ?? "Iniciar Sesión")
                                    .accessibilityHint("Inicia sesión con tu correo y contraseña")
                                    .accessibilityAddTraits(.isButton)

                                    HStack(spacing: geo.size.width * 0.01) {
                                        Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["no_account"] ?? "¿No tienes una cuenta?")
                                            .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.030))
                                            .foregroundColor(.black)
                                            .accessibilityHidden(true)

                                        NavigationLink(destination: Register()) {
                                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["join"] ?? "ÚNETE")
                                                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.030))
                                                .foregroundColor(.moradoMexicano)
                                        }
                                        .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["join"] ?? "Únete")
                                        .accessibilityHint("Navega a la pantalla de registro para crear una nueva cuenta")
                                    }
                                    .accessibilityElement(children: .combine)
                                    .accessibilityLabel("¿No tienes una cuenta? " + (infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["join"] ?? "Únete"))
                                    .accessibilityHint("Navega a la pantalla de registro para crear una nueva cuenta")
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
                        )
                        .position(x: geo.size.width * 0.42, y: geo.size.height * 0.17)
                        .accessibilityLabel("Logo de MatchÜp")
                        .accessibilityAddTraits(.isImage)
                        .accessibilityAddTraits(.isHeader)
                        .accessibilityFocused($isScreenFocused)
                    
                        VStack {
                            HStack {
                                Spacer()
                                LanguagePicker(selectedLanguage: $languageManager.selectedIdioma)
                                    .padding(.trailing, geo.size.width * 0.23)
                                    .padding(.top, geo.size.height * 0)
                                    .accessibilityLabel("Selector de idioma")
                                    .accessibilityHint("Cambia el idioma de la aplicación")
                            }
                            Spacer()
                        }
                    }
                }
                .onAppear {
                    // Focus the app title to announce it, ensuring layout has finished
                    guard !hasAnnounced else { return }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                        // Primero, enfocar el encabezado para que VoiceOver lo lea
                        isScreenFocused = true
                        // Luego, anunciar un mensaje adicional un poco después
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                            UIAccessibility.post(
                                notification: .announcement,
                                argument: "Pantalla de inicio de sesión. Ingresa tu correo electrónico y contraseña para acceder a MatchÜp"
                            )
                            hasAnnounced = true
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

