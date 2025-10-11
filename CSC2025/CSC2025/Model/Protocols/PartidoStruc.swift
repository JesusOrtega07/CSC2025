//
//  PartidoStruc.swift
//  CSC2025
//
//  Created by Dan Figueroa on 11/10/25.
//

import Foundation
//
//  PartidoData.swift
//  CSC2025
//
//  Created by Dan Figueroa on 11/10/25
//

import Foundation

struct PartidoStruc: Identifiable, Hashable {
    let id = UUID()
    let equipoLocal: String
    let equipoVisitante: String
    let etapa: String
    let hora: String
    let fecha: String
    let estadio: String
    
    var nombreCompleto: String {
        return "\(equipoLocal) vs \(equipoVisitante)"
    }
}
