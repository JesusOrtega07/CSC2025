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
    @State private var selectedIdioma: IdiomasEnum = .español

    var body: some View {
        NavigationStack {
            BackgroundView(imageName: "fondoMex") { geo in
                ZStack {
                    Rectangle()
                        .overlay(
                            VStack(spacing: geo.size.height * 0.02) {
                                Text("Registro en MatchÜp")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.055))
                                    .foregroundColor(.black)
                                    .bold()

                                Text("Las barreras solo existen en nuestra mente")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.025))
                                    .foregroundColor(.black)
                                    .bold()
                                    .padding(.bottom, geo.size.width * 0.05)

                                Text(infoIdiomas.first { $0.idioma == selectedIdioma }?.traducciones["email"] ?? "Correo")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                    .foregroundColor(.black)
                                    .bold()
                                    .padding(.trailing, geo.size.width * 0.66)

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

                                Text(infoIdiomas.first { $0.idioma == selectedIdioma }?.traducciones["password"] ?? "Contraseña")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                    .foregroundColor(.black)
                                    .bold()
                                    .padding(.trailing, geo.size.width * 0.54)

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
                                    },
                                    style: .standard(
                                        fontColor: .white,
                                        backgroundColor: .verdeMexicano,
                                        buttonName: infoIdiomas.first { $0.idioma == selectedIdioma }?.traducciones["login"] ?? "Iniciar Sesión",
                                        fontName: "Rammetto One",
                                        fontSize: geo.size.width * 0.04,
                                        width: geo.size.width * 0.45,
                                        height: geo.size.height * 0.06
                                    )
                                )

                                HStack(spacing: geo.size.width * -0) {
                                    Text("¿No tienes una cuenta?")
                                        .font(.custom("Rammetto One", size: geo.size.width * 0.030))
                                        .foregroundColor(.black)

                                    NavigationLink(destination: Register()) {
                                        Text("UNETE")
                                            .font(.custom("Rammetto One", size: geo.size.width * 0.030))
                                            .foregroundColor(.moradoMexicano)
                                    }
                                }
                            }
                        )
                        .foregroundColor(.white)
                        .frame(width: geo.size.width * 0.92,
                               height: geo.size.height * 0.60)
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
                            LanguagePicker(selectedLanguage: $selectedIdioma)
                                .padding(.trailing, geo.size.width * 0.23)
                                .padding(.top, geo.size.height * -0.02)
        
                        }
                        Spacer()
                    }
                }
            }
        }
    }
}

#Preview {
    LogIn()
}
