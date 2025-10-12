//
//  PartidosViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 11/10/2025
//

import Foundation
import SwiftUI
internal import Combine

class PartidosViewModel: ObservableObject {
    @Published var partidos: [PartidoStruc] = []
    @Published var partidoSeleccionado: PartidoStruc?
    @Published var mostrarPartidoDetalle: Bool = false
    @Published var showMapView: Bool = false
    
    init() {
        cargarPartidosPredeterminados()
    }
    
    private func cargarPartidosPredeterminados() {
        partidos = [
            PartidoStruc(
                equipoLocal: "Mexico",
                equipoVisitante: "España",
                etapa: "Fase de Grupos",
                hora: "15:00",
                fecha: "15 Nov 2025",
                estadio: "Estadio Azteca"
            ),
            PartidoStruc(
                equipoLocal: "Alemania",
                equipoVisitante: "Colombia",
                etapa: "Fase de Grupos",
                hora: "18:00",
                fecha: "16 Nov 2025",
                estadio: "Estadio Azteca",
            ),
            PartidoStruc(
                equipoLocal: "Argentina",
                equipoVisitante: "Peru",
                etapa: "Fase de Grupos",
                hora: "14:00",
                fecha: "20 Nov 2025",
                estadio: "Estadio Azteca",
            ),
            PartidoStruc(
                equipoLocal: "Brasil",
                equipoVisitante: "Francia",
                etapa: "Fase de Grupos",
                hora: "16:30",
                fecha: "25 Nov 2025",
                estadio: "Estadio Azteca",
            ),
            PartidoStruc(
                equipoLocal: "Italia",
                equipoVisitante: "Reino unido",
                etapa: "Fase de Grupos",
                hora: "19:00",
                fecha: "30 Nov 2025",
                estadio: "Estadio Azteca",
            )
        ]
    }
    
    func seleccionarPartido(_ partido: PartidoStruc) {
        partidoSeleccionado = partido
        mostrarPartidoDetalle = true
        print("Partido seleccionado: \(partido.nombreCompleto)")
    }
    
    func obtenerPartidosPorEtapa(_ etapa: String) -> [PartidoStruc] {
        return partidos.filter { $0.etapa == etapa }
    }
    
    func obtenerPartidosPorFecha(_ fecha: String) -> [PartidoStruc] {
        return partidos.filter { $0.fecha == fecha }
    }
}
