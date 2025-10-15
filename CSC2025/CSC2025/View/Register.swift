//
//  Register.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

struct Register: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = RegisterViewModel()
    @EnvironmentObject var languageManager: LanguageManager
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    let availableImages = ["user1", "user2", "user3", "user4", "user5", "user6"]

    var body: some View {
        if viewModel.isLoggedIn {
            CustomTabView()
                .environmentObject(LanguageManager())
                .transition(.move(edge: .trailing))
        } else {
            BackgroundView(imageName: "fondoMex") { geo in
                ZStack {
                    Rectangle()
                        .overlay(
                            VStack(spacing: geo.size.height * 0.016) {
                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["register_title"] ?? "Registro en MatchÜp")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.055))
                                    .foregroundColor(.black)
                                    .bold()
                                    .accessibilityAddTraits(.isHeader)
                                    .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["register_title"] ?? "Registro en MatchÜp")
                                    .accessibilityFocused($isScreenFocused)
                                
                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.026))
                                    .foregroundColor(.black)
                                    .bold()
                                    .padding(.bottom, geo.size.width * 0.03)
                                    .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                
                                VStack(spacing: 8) {
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["profile_picture"] ?? "Foto de perfil")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal, geo.size.width * 0.08)
                                        .accessibilityHidden(true)
                                    
                                    Button(action: {
                                        viewModel.showImagePicker = true
                                    }) {
                                        HStack(spacing: 12) {
                                            Image(viewModel.selectedImage)
                                                .resizable()
                                                .frame(width: 25, height: 25)
                                                .cornerRadius(6)
                                                .accessibilityHidden(true)
                                            
                                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["choose_photo"] ?? "Elegir foto")
                                                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.025))
                                                .foregroundColor(.black)
                                            
                                            Spacer()
                                            
                                            Image(systemName: "photo.on.rectangle")
                                                .font(.system(size: 16))
                                                .foregroundColor(.verdeMexicano)
                                                .accessibilityHidden(true)
                                        }
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(Color.white)
                                        .cornerRadius(geo.size.width * 0.02)
                                        .shadow(color: .gray, radius: geo.size.width * 0.008, x: 0, y: geo.size.height * 0.004)
                                    }
                                    .frame(maxWidth: geo.size.width * 0.6)
                                    .padding(.horizontal)
                                    .accessibilityLabel("Foto de perfil: \(viewModel.selectedImage)")
                                    .accessibilityHint("Selecciona una foto de perfil para tu cuenta")
                                    .accessibilityAddTraits(.isButton)
                                }
                                .padding(.bottom, geo.size.width * 0.01)
                                
                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["name"] ?? "Nombre")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                    .foregroundColor(.black)
                                    .bold()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, geo.size.width * 0.08)
                                    .accessibilityHidden(true)
                                
                                CustomTextField(
                                    placeholder: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["name_placeholder"] ?? "Johana Meliza Aguilar",
                                    text: $viewModel.name,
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
                                .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["name"] ?? "Nombre")
                                .accessibilityHint("Ingresa tu nombre completo")

                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                    .foregroundColor(.black)
                                    .bold()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, geo.size.width * 0.08)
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
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, geo.size.width * 0.08)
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
                                .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["password"] ?? "Contraseña")
                                .accessibilityHint("Crea una contraseña segura para tu cuenta")
                                
                                HStack {
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["has_disability"] ?? "¿Tienes alguna discapacidad?")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.032))
                                        .foregroundColor(.black)
                                        .bold()
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.5)
                                        .accessibilityHidden(true)
                                    
                                    Spacer()
                                    
                                    Toggle("", isOn: $viewModel.hasDisability)
                                        .labelsHidden()
                                        .tint(.verdeMexicano)
                                        .onChange(of: viewModel.hasDisability) { oldValue, newValue in
                                            if newValue {
                                                viewModel.showConfiguration = true
                                            }
                                        }
                                        .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["has_disability"] ?? "¿Tienes alguna discapacidad?")
                                        .accessibilityHint("Activa para configurar opciones de accesibilidad")
                                        .accessibilityValue(viewModel.hasDisability ? "Sí" : "No")
                                }
                                .padding(.horizontal, geo.size.width * 0.08)
                                .padding(.vertical, geo.size.width * 0.01)
                                .accessibilityElement(children: .combine)
                                
                                HStack(spacing: 10) {
                                    Button(action: {
                                        viewModel.acceptedTerms.toggle()
                                    }) {
                                        Image(systemName: viewModel.acceptedTerms ? "checkmark.square.fill" : "square")
                                            .resizable()
                                            .frame(width: 24, height: 24)
                                            .foregroundColor(viewModel.acceptedTerms ? .verdeMexicano : .gray)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                    .accessibilityHidden(true)
                                    
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["terms"] ?? "Acepto términos y condiciones")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.028))
                                        .foregroundColor(.black)
                                        .onTapGesture {
                                            viewModel.acceptedTerms.toggle()
                                        }
                                }
                                .padding(.horizontal, geo.size.width * 0.08)
                                .padding(.bottom, geo.size.width * 0.03)
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["terms"] ?? "Acepto términos y condiciones")
                                .accessibilityHint("Activa para aceptar los términos y condiciones")
                                .accessibilityValue(viewModel.acceptedTerms ? "Aceptado" : "No aceptado")
                                .accessibilityAddTraits(.isButton)
                                
                                CustomButton(
                                    action: {
                                        viewModel.login()
                                    },
                                    style: .standard(
                                        fontColor: .white,
                                        backgroundColor: viewModel.acceptedTerms ? .verdeMexicano : .gray.opacity(0.6),
                                        buttonName: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["register"] ?? "Registrarse",
                                        fontName: FontUtility.rammetto.name,
                                        fontSize: geo.size.width * 0.04,
                                        width: geo.size.width * 0.45,
                                        height: geo.size.height * 0.06
                                    )
                                )
                                .disabled(!viewModel.acceptedTerms)
                                .animation(.easeInOut, value: viewModel.acceptedTerms)
                                .accessibilityLabel(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["register"] ?? "Registrarse")
                                .accessibilityHint(viewModel.acceptedTerms ? "Completa tu registro en MatchÜp" : "Debes aceptar los términos y condiciones para continuar")
                                .accessibilityAddTraits(.isButton)
                                .accessibilityRemoveTraits(viewModel.acceptedTerms ? [] : .isButton)
                            }
                        )
                        .foregroundColor(.white)
                        .frame(width: geo.size.width * 0.92, height: geo.size.height * 0.85)
                        .cornerRadius(geo.size.width * 0.07)
                        .position(x: geo.size.width / 2, y: geo.size.height * 0.43)
                        .allowsHitTesting(true)

                    Logo(
                        style: .horizontal(
                            imageName: "mascotaMex",
                            title: "MatchÜp",
                            imageWidth: geo.size.width * 0.7,
                            imageHeight: geo.size.height * 0.44,
                            fontSize: geo.size.width * 0.085,
                            spacing: geo.size.height * -0.12,
                            titleColor: .white,
                            shadowEnabled: true,
                            animationEnabled: true
                        )
                    )
                    .position(x: geo.size.width * 0.34, y: geo.size.height * 0.93)
                    .allowsHitTesting(false)
                    .accessibilityLabel("Logo de MatchÜp")
                    .accessibilityAddTraits(.isImage)
                }
                .onAppear {
                    guard !hasAnnounced else { return }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                        isScreenFocused = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                            UIAccessibility.post(
                                notification: .announcement,
                                argument: "Pantalla de registro. Completa el formulario con tu información para crear una cuenta en MatchÜp"
                            )
                            hasAnnounced = true
                        }
                    }
                }
                .sheet(isPresented: $viewModel.showConfiguration) {
                    Configuration()
                        .environmentObject(languageManager)
                        .presentationDetents([.fraction(0.72)])
                }
                .sheet(isPresented: $viewModel.showImagePicker) {
                    ImagePickerComponent(
                        selectImage: $viewModel.selectedImage,
                        availableImages: availableImages
                    )
                    .presentationDetents([.medium])
                }
            }
        }
    }
}
#Preview {
    Register()
        .environmentObject(LanguageManager())
}
