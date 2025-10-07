//
//  File.swift
//  CSC2025
//
//  Created by Jesus Ortega on 06/10/25.
//

import Foundation

import Foundation

enum FontUtility { // Model
    case bold
    case medium
    case regular
    case semiBold
    case rammetto
    
    var name: String{
        switch self {
            case .bold:
                return "Poppins-Bold"
            case .medium:
                return "Poppins-Medium"
            case .regular:
                return "Poppins-Regular"
            case .semiBold:
                return "Poppins-SemiBold"
            case .rammetto:
                return "RammettoOne"
        }
    }
}

