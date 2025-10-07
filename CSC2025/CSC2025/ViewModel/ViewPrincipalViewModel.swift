//
//  ViewPrincipalViewModel.swift
//  CSC2025
//
//  Created by Dan Figueroa on 07/10/25.
//

import Foundation
internal import Combine

class ViewPrincipalViewModel: ObservableObject {
    @Published var username = "Andy"
    @Published var userImage = "memoji6"
    @Published var selectedFilter: String = "Cerca de ti"
    
    func changeFilter(to newFilter: String) {
        selectedFilter = newFilter
    }
}
