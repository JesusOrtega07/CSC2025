//
//  FeatureItem.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//

import Foundation
import SwiftUI

struct FeatureItem: Identifiable {
    let id = UUID()
    let imagen: String
    let texto: String        
    let fondo: Color
}
