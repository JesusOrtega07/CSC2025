//
//  Tab.swift
//  CSC2025
//
//  Created by Dan Figueroa on 10/10/25.
//

import SwiftUI

enum Tab: String, CaseIterable {
    case inicio = "Inicio"
    case explorar = "Explorar"
    case grupos = "Clubes"
    case partidos = "Partidos"
    case perfil = "Perfil"
    
    var iconName: String {
        switch self {
        case .inicio: return "house.fill"
        case .explorar: return "mappin.and.ellipse.circle.fill"
        case .grupos: return "person.3.fill"
        case .partidos: return "soccerball"
        case .perfil: return "person.crop.circle"
        }
    }
}
