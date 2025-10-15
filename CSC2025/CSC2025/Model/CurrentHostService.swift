//
//  CurrentCountryService.swift
//  CSC2025
//
//  Created by Jesus Ortega on 14/10/25.
//

import Foundation
import SwiftUI

class CurrentHostService {
    static let shared = CurrentHostService()

    private(set) var currentHost: HostEnum = .mexicoCity
    private(set) var currentPet: HostPetEnum = .clutch
    private(set) var currentPetMainColor: Color = HostPetEnum.zayu.mainColor
    
    private init() {}
    
    
    func changeHost(to host: HostEnum) {
        self.currentHost = host
        updatePetForHost(host)
    }
    
    func changePet(to pet: HostPetEnum) {
        self.currentPet = pet
    }

    func getCurrentPetName() -> String {
        return currentPet.rawValue
    }
    
    func getCurrentPet() -> HostPetEnum {
        return currentPet
    }
    
    func gerCurrentPetMainColor() -> Color{
        return currentPet.mainColor
    }
    
    func getCurrentPetProfileIconName() -> String{
        return currentPet.petIcon
    }
    
    
    func getCurrentHostName() -> String {
        switch currentHost {
        case .mexicoCity:
            return "Ciudad de México"
        case .toronto:
            return "Toronto"
        case .miami:
            return "Miami"
        }
    }
    
    func resetToDefault() {
        currentHost = .mexicoCity
        currentPet = .zayu
    }
    
    private func updatePetForHost(_ host: HostEnum) {
        switch host {
        case .mexicoCity:
            currentPet = .zayu
        case .toronto:
            currentPet = .maple
        case .miami:
            currentPet = .clutch
        }
    }
}


extension CurrentHostService {
    var isMexicoCity: Bool { currentHost == .mexicoCity }
    var isToronto: Bool { currentHost == .toronto }
    var isMiami: Bool { currentHost == .miami }
    var hostName: String { getCurrentHostName() }
    var petName: String { getCurrentPetName() }
}
