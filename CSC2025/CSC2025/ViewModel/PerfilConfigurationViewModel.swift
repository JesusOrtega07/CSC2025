//
//  PerfilConfigurationViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 15/10/25.
//

import Foundation
import SwiftUI
internal import Combine

class PerfilConfigurationViewModel: ObservableObject {
    @Published var noticacion: Bool = false
    @Published var subtitulos: Bool = false
    @Published var comunicacionTexto: Bool = false
    @Published var controlVoz: Bool = false
    @Published var noNecesito: Bool = true
}
