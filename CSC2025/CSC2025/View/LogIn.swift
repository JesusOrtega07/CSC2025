//
//  LogIn.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

struct LogIn: View {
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
                            
                            Text("Correo")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                .foregroundColor(.black)
                                .bold()
                                .padding(.trailing, geo.size.width * 0.66)
                            
                            CustomTextField(
                                placeholder: "ejemplo@gmail.com",
                                text: .constant(""),
                                type: .normal,
                                backgroundColor: .white,
                                foregroundColor: .black,
                                tittleColor: .black,
                                cornerRadius: geo.size.width * 0.025,
                                height: geo.size.height * 0.055
                            )
                            .padding(.horizontal)
                            .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)
                            
                            Text("Contraseña")
                                .font(.custom("Rammetto One", size: geo.size.width * 0.035))
                                .foregroundColor(.black)
                                .bold()
                                .padding(.trailing, geo.size.width * 0.54)
                            
                            CustomTextField(
                                placeholder: "********",
                                text: .constant(""),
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
                                action: { print("login")
                                },
                                style: .standard(
                                    fontColor: .white,
                                    backgroundColor: .verdeMexicano,
                                    buttonName: "LogIn",
                                    fontName: "Rammetto One",
                                    fontSize: geo.size.width * 0.04,
                                    width: geo.size.width * 0.45,
                                    height: geo.size.height * 0.06
                                )
                            )
                            
                            HStack(spacing: geo.size.width * -0.046) {
                                Text("¿No tienes una cuenta?")
                                    .font(.custom("Rammetto One", size: geo.size.width * 0.030))
                                    .foregroundColor(.black)
                                
                                CustomButton(
                                    action: { print("UNETE") },
                                    style: .standard(
                                        fontColor: .moradoMexicano,
                                        backgroundColor: .white,
                                        buttonName: "ÚNETE",
                                        fontName: "Rammetto One",
                                        fontSize: geo.size.width * 0.030,
                                        width: geo.size.width * 0.14,
                                        height: geo.size.height * 0.045
                                    )
                                )
                            }
                        }
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 0.92,
                           height: geo.size.height * 0.60)
                    .cornerRadius(geo.size.width * 0.07)
                    .position(x: geo.size.width / 2,
                              y: geo.size.height * 0.55)
                
                HStack(spacing: geo.size.width * -0.18) {
                    Image("mascotaMex")
                        .resizable()
                        .frame(width: geo.size.width * 0.5,
                               height: geo.size.height * 0.34)
                        .shadow(color: .black.opacity(0.2),
                                radius: geo.size.width * 0.015,
                                x: -geo.size.width * 0.02,
                                y: geo.size.height * 0.01)
                    
                    Text("MatchÜp")
                        .font(.custom("Rammetto One", size: geo.size.width * 0.085))
                        .foregroundColor(.white)
                        .bold()
                }
                .position(x: geo.size.width * 0.42, y: geo.size.height * 0.17)
            }
        }
    }
}

#Preview {
    LogIn()
}
