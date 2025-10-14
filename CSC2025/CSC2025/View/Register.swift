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
                                
                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.026))
                                    .foregroundColor(.black)
                                    .bold()
                                    .padding(.bottom, geo.size.width * 0.03)
                                
                                VStack(spacing: 8) {
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["profile_picture"] ?? "Foto de perfil")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                        .foregroundColor(.black)
                                        .bold()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal, geo.size.width * 0.08)
                                    
                                    Button(action: {
                                        viewModel.showImagePicker = true
                                    }) {
                                        HStack(spacing: 12) {
                                            Image(viewModel.selectedImage)
                                                .resizable()
                                                .frame(width: 25, height: 25)
                                                .cornerRadius(6)
                                            
                                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["choose_photo"] ?? "Elegir foto")
                                                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.025))
                                                .foregroundColor(.black)
                                            
                                            Spacer()
                                            
                                            Image(systemName: "photo.on.rectangle")
                                                .font(.system(size: 16))
                                                .foregroundColor(.verdeMexicano)
                                        }
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(Color.white)
                                        .cornerRadius(geo.size.width * 0.02)
                                        .shadow(color: .gray, radius: geo.size.width * 0.008, x: 0, y: geo.size.height * 0.004)
                                    }
                                    .frame(maxWidth: geo.size.width * 0.6)
                                    .padding(.horizontal)
                                }
                                .padding(.bottom, geo.size.width * 0.01)
                                
                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["name"] ?? "Nombre")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                    .foregroundColor(.black)
                                    .bold()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, geo.size.width * 0.08)
                                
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

                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                                    .foregroundColor(.black)
                                    .bold()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, geo.size.width * 0.08)
                                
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
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, geo.size.width * 0.08)
                                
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
                                
                                HStack {
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["has_disability"] ?? "¿Tienes alguna discapacidad?")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.032))
                                        .foregroundColor(.black)
                                        .bold()
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.5)
                                    
                                    Spacer()
                                    
                                    Toggle("", isOn: $viewModel.hasDisability)
                                        .labelsHidden()
                                        .tint(.verdeMexicano)
                                        .onChange(of: viewModel.hasDisability) { oldValue, newValue in
                                            if newValue {
                                                viewModel.showConfiguration = true
                                            }
                                        }
                                }
                                .padding(.horizontal, geo.size.width * 0.08)
                                .padding(.vertical, geo.size.width * 0.01)
                                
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
                                    
                                    Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["terms"] ?? "Acepto términos y condiciones")
                                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.028))
                                        .foregroundColor(.black)
                                        .onTapGesture {
                                            viewModel.acceptedTerms.toggle()
                                        }
                                }
                                .padding(.horizontal, geo.size.width * 0.08)
                                .padding(.bottom, geo.size.width * 0.03)
                                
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
