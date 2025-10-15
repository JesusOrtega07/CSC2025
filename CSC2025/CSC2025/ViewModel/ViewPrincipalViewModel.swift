//
//  ViewPrincipalViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//

import Foundation
import SwiftUI
internal import Combine

class ViewPrincipalViewModel: ObservableObject {
    @Published var username: String
    @Published var userImage: String
    @Published var selectedFilter: String
    @Published var showChatView: Bool = false
    @Published var showMapView: Bool = false
    @Published var selectedTab: Tab = .inicio
    @Published var featureItems: [FeatureItem]
    @Published var mapaModoInicial: MapMode = .both
    @Published var userLocation: (lat: Double, lon: Double) = (14.8768616736667, -92.25861461636524)
    @Published var filterChanged: Bool = false
    @Published var text: String = ""
    init(
        username: String = "Andy",
        userImage: String = "user2",
        selectedFilter: String = "Cerca de ti"
    ) {
        self.username = username
        self.userImage = userImage
        self.selectedFilter = selectedFilter
        self.featureItems = [
            FeatureItem(
                imagen: "ZayuCamera",
                texto: "Apunta con la cámara y descubre el valor exacto en tu moneda.",
                fondo: .moradoMexicano
            ),
            FeatureItem(
                imagen: "huddle talk",
                texto: "Habla con Zayu, tu asistente mundialista",
                fondo: .verdeMexicano
            ),
            FeatureItem(
                imagen: "ZayuMaps",
                texto: "Viaja acompañado de Zayu, tu guia mundialista.",
                fondo: .moradoMexicano
            )
        ]
    }
    
    func selectFilter(_ filter: String) {
        guard filter != selectedFilter else { return }
        
        withAnimation(.easeInOut(duration: 0.3)) {
            selectedFilter = filter
            filterChanged.toggle()
        }
    }
    
    func exploreButtonTapped() {
        print("Explorar presionado - Modo: Grupos")
        mapaModoInicial = .groups
        selectedTab = .explorar
    }
    
    func handleFeatureSelection(_ index: Int) {
        let item = featureItems[index]
        print("Botón \(index + 1) presionado: \(item.imagen)")
        
        switch index {
        case 0:
            print("Cámara seleccionada")
        case 1:
            showChatView = true
        case 2:
            print("Mapa seleccionado - Modo: Estadios")
            mapaModoInicial = .stadiums
            selectedTab = .explorar
        default:
            break
        }
    }
    
    func handlePartidoSelection(local: String, visitante: String) {
        print("Partido seleccionado: \(local) vs \(visitante)")
    }
    
    func changeTab(_ tab: Tab) {
        if tab == .explorar {
            mapaModoInicial = .both
        }
        selectedTab = tab
    }
    
    func updateUserLocation(lat: Double, lon: Double) {
        userLocation = (lat, lon)
    }
}
