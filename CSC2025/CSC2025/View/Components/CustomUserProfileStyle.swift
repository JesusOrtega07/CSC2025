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
    
    @State private var locationManager = CLLocationManager()
    @State private var location: String = "Ubicando..."
    @State private var animateRadar = false
    
    var body: some View {
        switch style {
            
        // MARK: - 1. Tarjeta de bienvenida
        case .welcomeCard(let username, let borderColor, let textSize, let imageName):
            HStack(spacing: 10) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Bienvenid@ \(username)")
                        .font(.system(size: textSize, weight: .bold))
                        .foregroundColor(.primary)
                    
                    HStack {
                        Image("marcador")
                            .resizable()
                            .frame(width: 15, height: 13)
                        Text(location)
                            .font(.system(size: textSize - 4))
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 40)
                    .stroke(borderColor, lineWidth: 2)
            )
            .cornerRadius(40)
            .onAppear { fetchLocation() }
        
        // MARK: - 2. Aura rellena con animación suave tipo radar
        case .auraProfile(let imageName, let auraColors, let size):
            ZStack {
                Circle()
                    .fill(auraColors.first?.opacity(0.4) ?? .clear)
                    .frame(width: size * 1.1, height: size * 1.1)
                ForEach(1..<auraColors.count, id: \.self) { index in
                    Circle()
                        .fill(auraColors[index].opacity(0.3))
                        .frame(width: size * (1.3 + CGFloat(index) * 0.2),
                               height: size * (1.3 + CGFloat(index) * 0.2))
                        .scaleEffect(animateRadar ? 1.15 : 0.95)
                        .animation(
                            Animation.easeInOut(duration: 2)
                                .repeatForever()
                                .delay(Double(index) * 0.3),
                            value: animateRadar
                        )
                }
                Image(imageName)
                    .resizable()
                    .frame(width: size, height: size)
                    .clipShape(Circle())
                    .shadow(color: .gray.opacity(0.3), radius: 8)
            }
            .onAppear {
                animateRadar = true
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
    
    // MARK: - Obtener ubicación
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
    VStack(spacing: 40) {
        CustomUserProfile(
            style: .auraProfile(
                imageName: "Español",
                auraColors: [.blue, .cyan, .teal],
                size: 100
            )
        )
    }
    .padding()
}
