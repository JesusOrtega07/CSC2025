//
//  CustomUserProfileStyle.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//

import SwiftUI
import CoreLocation

enum CustomUserProfileStyle {
    case welcomeCard(
        username: String,
        borderColor: Color,
        textSize: CGFloat,
        imageName: String
    )
    
    case auraProfile(
        imageName: String,
        auraColors: [Color],
        size: CGFloat
    )
    
    case circleAvatar(
        imageName: String,
        circleColor: Color,
        size: CGFloat
    )
    
    case verticalProfile(
        imageName: String,
        circleColor: Color,
        username: String,
        size: CGFloat
    )
}

struct CustomUserProfile: View {
    let style: CustomUserProfileStyle
    
    // MARK: - Location
    @State private var locationManager = CLLocationManager()
    @State private var location: String = "Ubicando..."
    
    var body: some View {
        switch style {
            
        // MARK: - 1. Tarjeta de bienvenida
        case .welcomeCard(let username, let borderColor, let textSize, let imageName):
            HStack(spacing: 12) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Bienvenido \(username)")
                        .font(.system(size: textSize, weight: .bold))
                        .foregroundColor(.primary)
                    
                    HStack {
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.gray)
                        Text(location)
                            .font(.system(size: textSize - 4))
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(borderColor, lineWidth: 2)
            )
            .cornerRadius(30)
            .onAppear { fetchLocation() }
        
        // MARK: - 2. Aura con ondas concéntricas
        case .auraProfile(let imageName, let auraColors, let size):
            ZStack {
                ForEach(0..<auraColors.count, id: \.self) { index in
                    Circle()
                        .fill(auraColors[index])
                        .frame(width: size + CGFloat(index * 40),
                               height: size + CGFloat(index * 40))
                }
                Image(imageName)
                    .resizable()
                    .frame(width: size, height: size)
                    .clipShape(Circle())
            }
            
        // MARK: - 3. Círculo sólido
        case .circleAvatar(let imageName, let circleColor, let size):
            ZStack {
                Circle()
                    .fill(circleColor)
                    .frame(width: size, height: size)
                Image(imageName)
                    .resizable()
                    .frame(width: size * 0.8, height: size * 0.8)
                    .clipShape(Circle())
            }
            
        // MARK: - 4. Perfil vertical
        case .verticalProfile(let imageName, let circleColor, let username, let size):
            VStack {
                ZStack {
                    Circle()
                        .fill(circleColor)
                        .frame(width: size, height: size)
                    Image(imageName)
                        .resizable()
                        .frame(width: size * 0.8, height: size * 0.8)
                        .clipShape(Circle())
                }
                
                Text(username)
                    .font(.headline)
                    .padding(.top, 8)
            }
        }
    }
    
    // MARK: - Función para obtener ubicación (estado)
    func fetchLocation() {
        let manager = CLLocationManager()
        manager.requestWhenInUseAuthorization()
        if let loc = manager.location {
            CLGeocoder().reverseGeocodeLocation(loc) { placemarks, _ in
                if let state = placemarks?.first?.administrativeArea {
                    location = state
                } else {
                    location = "Desconocido"
                }
            }
        }
    }
}

#Preview {
        CustomUserProfile(
            style: .welcomeCard(
                username: "Andy",
                borderColor: .green,
                textSize: 18,
                imageName: "Español"
            )
        )
}
