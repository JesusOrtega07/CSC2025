//
//  PerfilConfiguration.swift
//  CSC2025
//
//  Created by Dan Figueroa on 15/10/25.
//

import SwiftUI

struct PerfilConfiguration: View {
    @StateObject private var viewModel = PerfilConfigurationViewModel()
    var body: some View {
        GeometryReader{geo in
            ZStack{
                VStack{
                    Text("Notificaciones")
                    
                    /*AccessibilityOption(systemImageName: "bell.fill", key: "Tskjfhw", isOn: $viewModel.noticacion)
                    */
                }
                
            }
            
        }
            
    }
        
        
}


#Preview {
    PerfilConfiguration()
        
}
