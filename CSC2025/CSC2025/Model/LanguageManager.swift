//
//  LanguageManager.swift
//  CSC2025
//
//  Created by Dan Figueroa on 05/10/25.
//

import Foundation
import SwiftUI
internal import Combine

class LanguageManager: ObservableObject {
    @Published var selectedIdioma: IdiomasEnum = .español
}
