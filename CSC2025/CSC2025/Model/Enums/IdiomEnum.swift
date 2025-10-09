//
//  IdiomEnum.swift
//  CSC2025
//
//  Created by Dan Figueroa on 05/10/25.
//

import Foundation

enum IdiomasEnum: String, CaseIterable {
    case español = "Español"
    case ingles = "English"
    case portugues = "Português"
    case frances = "Français"
    case chinoMandarin = "中文"

    var imageName: String {
        switch self {
        case .español: return "Español"
        case .ingles: return "Ingles"
        case .portugues: return "Portugues"
        case .frances: return "Frances"
        case .chinoMandarin: return "ChinoM"
        }
    }
}
