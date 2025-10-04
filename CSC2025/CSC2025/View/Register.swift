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

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Image("fondoMex")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()

                Rectangle()
                    .overlay(
                        VStack(spacing: geo.size.height * 0.02) {
                            Text("Bienvenido a MatchÜp")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.055))
                                .foregroundColor(.black)
                                .bold()

                            Text("Las barreras solo existen en nuestra mente")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.025))
                                .foregroundColor(.black)
                                .bold()
                                .padding(.bottom, geo.size.width * 0.05)

                            // Nombre
                            Text("Nombre")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.08)

                            CustomTextField(
                                placeholder: "Johana Meliza Aguilar",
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

                            // Correo
                            Text("Correo")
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

                            // Contraseña
                            Text("Contraseña")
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

                            // Toggle discapacidad
                            HStack {
                                Text("¿Tienes alguna discapacidad?")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.032))
                                    .foregroundColor(.black)
                                    .bold()
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.5)

                                Spacer()

                                Toggle("", isOn: $hasDisability)
                                    .labelsHidden()
                                    .tint(.verdeMexicano)
                            }
                            .padding(.horizontal, geo.size.width * 0.08)
                            .padding(.top, geo.size.width * 0.04)
                            .padding(.bottom, geo.size.width * 0.04)

                            // Botón registro
                            CustomButton(
                                action: {
                                    print("Registro con email: \(email), password: \(password), discapacidad: \(hasDisability)")
                                },
                                style: .standard(
                                    fontColor: .white,
                                    backgroundColor: .verdeMexicano,
                                    buttonName: "Registrarse",
                                    fontName: "Rammetto One",
                                    fontSize: geo.size.width * 0.04,
                                    width: geo.size.width * 0.45,
                                    height: geo.size.height * 0.06
                                )
                            )
                        }
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 0.92,
                           height: geo.size.height * 0.74)
                    .cornerRadius(geo.size.width * 0.07)
                    .position(x: geo.size.width / 2,
                              y: geo.size.height * 0.42)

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
            }
        }
    }
}

#Preview {
    Register()
}
