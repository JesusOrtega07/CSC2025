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
    @Published var featureItems: [FeatureItem]

    init(
        username: String = "Andy",
        userImage: String = "memoji6",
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
                texto: "Conecta y chatea con personas de todo el mundo en tiempo real.",
                fondo: .verdeMexicano
            ),
            FeatureItem(
                imagen: "ZayuMaps",
                texto: "Encuentra lugares y eventos culturales cerca de tu ubicación.",
                fondo: .moradoMexicano
            )
        ]
    }

    // MARK: - Métodos
    func selectFilter(_ filter: String) {
        selectedFilter = filter
    }

    func exploreButtonTapped() {
        print("Explorar presionado")
    }

    func handleFeatureSelection(_ index: Int) {
        let item = featureItems[index]
        print("Botón \(index + 1) presionado: \(item.imagen)")
    }

    func handlePartidoSelection(local: String, visitante: String) {
        print("Partido seleccionado: \(local) vs \(visitante)")
    }
}
