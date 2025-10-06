//
//  Register.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

struct Register: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var hasDisability = false
    @State private var acceptedTerms = false
    @State private var showConfiguration = false
    @EnvironmentObject var languageManager: LanguageManager

    var body: some View {
        BackgroundView(imageName: "fondoMex") { geo in
            ZStack {
                Rectangle()
                    .overlay(
                        VStack(spacing: geo.size.height * 0.014) {
                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["register_title"] ?? "Registro en MatchÜp")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.055))
                                .foregroundColor(.black)
                                .bold()

                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["slogan"] ?? "Las barreras solo existen en nuestra mente")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.026))
                                .foregroundColor(.black)
                                .bold()
                                .padding(.bottom, geo.size.width * 0.03)

                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["name"] ?? "Nombre")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.08)

                            CustomTextField(
                                placeholder: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["name_placeholder"] ?? "Johana Meliza Aguilar",
                                text: $name,
                                type: .normal,
                                backgroundColor: .white,
                                foregroundColor: .black,
                                tittleColor: .black,
                                cornerRadius: geo.size.width * 0.025,
                                height: geo.size.height * 0.055
                            )
                            .padding(.horizontal)
                            .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)

                            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["email"] ?? "Correo")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.08)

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
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.08)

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

                            HStack {
                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["has_disability"] ?? "¿Tienes alguna discapacidad?")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.032))
                                    .foregroundColor(.black)
                                    .bold()
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)

                                Spacer()

                                Toggle("", isOn: $hasDisability)
                                                                    .labelsHidden()
                                                                    .tint(.verdeMexicano)
                                                                    .onChange(of: hasDisability) { newValue in
                                                                        if newValue {
                                                                            showConfiguration = true                                   }
                                                                    }
                            }
                            .padding(.horizontal, geo.size.width * 0.08)
                            .padding(.top, geo.size.width * 0.01)
                            .padding(.bottom, geo.size.width * 0.01)
                            
                            HStack(spacing: 10) {
                                Button(action: {
                                    acceptedTerms.toggle()
                                }) {
                                    Image(systemName: acceptedTerms ? "checkmark.square.fill" : "square")
                                        .resizable()
                                        .frame(width: 24, height: 24)
                                        .foregroundColor(acceptedTerms ? .verdeMexicano : .gray)
                                }
                                .buttonStyle(PlainButtonStyle())

                                Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["terms"] ?? "Acepto términos y condiciones")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.028))
                                    .foregroundColor(.black)
                                    .onTapGesture {
                                        acceptedTerms.toggle()
                                    }
                            }
                            .padding(.horizontal, geo.size.width * 0.08)
                            .padding(.bottom, geo.size.width * 0.03)
                            
                            CustomButton(
                                action: {
                                    print("Registro con email: \(email), password: \(password), discapacidad: \(hasDisability)")
                                },
                                style: .standard(
                                    fontColor: .white,
                                    backgroundColor: .verdeMexicano,
                                    buttonName: infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones["register"] ?? "Registrarse",
                                    fontName: "Rammetto One",
                                    fontSize: geo.size.width * 0.04,
                                    width: geo.size.width * 0.45,
                                    height: geo.size.height * 0.06
                                )
                            ).disabled(!acceptedTerms)
                        }
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 0.92,
                           height: geo.size.height * 0.80)
                    .cornerRadius(geo.size.width * 0.07)
                    .position(x: geo.size.width / 2,
                              y: geo.size.height * 0.39)

                Logo(
                    imageName: "mascotaMex",
                    title: "MatchÜp",
                    imageWidth: geo.size.width * 0.9,
                    imageHeight: geo.size.height * 0.47,
                    fontSize: geo.size.width * 0.075,
                    spacing: geo.size.width * -0.33,
                    titleColor: .white,
                    shadowEnabled: true,
                    animationEnabled: true
                )
                .position(x: geo.size.width * 0.23, y: geo.size.height * 0.90)
                .sheet(isPresented: $showConfiguration) {
                                Configuration()
                                    .environmentObject(languageManager)
                                    .presentationDetents([ .large])
                }
            }
        }
    }
}

#Preview {
    Register()
        .environmentObject(LanguageManager())
}
