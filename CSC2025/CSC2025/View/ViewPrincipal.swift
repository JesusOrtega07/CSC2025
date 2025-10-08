//
//  ViewPrincipal.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//

import SwiftUI

struct ViewPrincipal: View {
    @State private var username = "Andy"
    @State private var userImage = "memoji6"
    @EnvironmentObject var languageManager: LanguageManager
    @State private var selectedFilter: String = "Cerca de ti"

    let featureItems = [
        FeatureItem(
            imagen: "ZayuCamera",
            texto: "Apunta con la cámara y descubre el valor exacto en tu moneda.",
            fondo: .moradoMexicano
        ),
        FeatureItem(
            imagen: "huddle talk",
            texto: "Conecta y chatea con personas de todo el mundo en tiempo real.",
            fondo: .verdeMexicano
        ),
        FeatureItem(
            imagen: "ZayuMaps",
            texto: "Encuentra lugares y eventos culturales cerca de tu ubicación.",
            fondo: .moradoMexicano
        )
    ]
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.11)
                    .ignoresSafeArea()
                
                HStack (spacing: -200){
                    CustomUserProfile(
                        style: .welcomeCard(
                            username: username,
                            borderColor: .verdeMexicano,
                            textSize: 18,
                            imageName: userImage
                        )
                    )
                    .padding(.bottom, geo.size.height * 0.9)
                    .padding(.leading, geo.size.height * 0.02)
                    
                    VStack {
                        HStack {
                            Spacer()
                            LanguagePicker(selectedLanguage: $languageManager.selectedIdioma)
                                .padding(.top, geo.size.height * 0.006)
                        }
                        Spacer()
                    }.padding(.trailing, geo.size.height * 0.02)
                }
                
                Eslogan(
                    imageNames: ["nous26","somos26", "we are"],
                    size: 250,
                    duration: 2.5
                ).position(x: geo.size.width / 2, y: geo.size.height * 0.15)
     
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        SearchBarComponent()
                            .padding(.top, geo.size.height * 0.02)
                            .padding(.bottom, geo.size.height * 0.03)
                        
                        Text("Conecta con:")
                            .font(.custom("Poppins-Bold", size: geo.size.width * 0.070))
                            .foregroundColor(.black)
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, geo.size.width * 0.05)
                    
                        HStack(spacing: 5) {
                            ForEach(["Cerca de ti", "Amigos", "Todos"], id: \.self) { title in
                                CustomButton(
                                    action: {
                                        print("hola")
                                    },
                                    style: .standard(
                                        fontColor: selectedFilter == title ? .white : .black,
                                        backgroundColor: selectedFilter == title
                                            ? .moradoMexicano
                                            : .moradoMexicano.opacity(0.009),
                                        buttonName: title,
                                        fontName: "Poppins",
                                        fontSize: 12,
                                        width: 100,
                                        height: 26
                                    )
                                )
                                .animation(.easeInOut(duration: 0.3), value: selectedFilter)
                            }
                        }
                        .padding(.top, 5)
                        
                        ZStack {
                            CustomUserProfile(
                                style: .auraProfile(
                                    imageName: userImage,
                                    auraColors: [
                                        .verdeMexicano,
                                        .verdeMexicano.opacity(0.8),
                                        .verdeMexicano.opacity(0.6)
                                    ],
                                    size: geo.size.width * 0.45
                                )
                            )
                            
                            VStack {
                                Spacer()
                                CustomButton(
                                    action: { print("Explorar") },
                                    style: .standard(
                                        fontColor: .white,
                                        backgroundColor: .moradoMexicano,
                                        buttonName: "Explorar",
                                        fontName: "Poppins",
                                        fontSize: 18,
                                        width: 140,
                                        height: 45
                                    )
                                )
                                .bold()
                            }
                        }
                        .frame(height: geo.size.width * 0.65)
                        .padding(.top, geo.size.height * 0.03)
                        

                        VStack(alignment: .leading, spacing: 15) {
                            Text("Descubre más")
                                .font(.custom("Poppins-Bold", size: geo.size.width * 0.060))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.05)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 15) {
                                    ForEach(featureItems.indices, id: \.self) { index in
                                        let item = featureItems[index]
                                        CustomRectangle(
                                            estilo: .info(
                                                imagen: item.imagen,
                                                texto: item.texto,
                                                fondo: item.fondo,
                                                tamaño: CGSize(width: 280, height: 120),
                                                action: {
                                                    print("Botón \(index + 1) presionado: \(item.imagen)")
                                                }
                                            )
                                        )
                                    }
                                }
                                .padding(.horizontal, geo.size.width * 0.05)
                                .padding(.vertical, 18)
                            }
                            .fixedSize(horizontal: false, vertical: true) 
                        }
                        .padding(.top, geo.size.height * 0.03)
                    }
                    .frame(width: geo.size.width)
                    .padding(.bottom, geo.size.height * 0.50)
                }
                .padding(.top, geo.size.height * 0.19)
                
                CustomTabView()
            }
        }
    }
}

struct FeatureItem {
    let imagen: String
    let texto: String
    let fondo: Color
}

#Preview {
    ViewPrincipal()
        .environmentObject(LanguageManager())
}
