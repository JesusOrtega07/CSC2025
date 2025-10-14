//
//  CaptureView.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 14/10/25.
//

import SwiftUI


// MARK: - CaptureView
struct CaptureView: View {
    @StateObject var scanProvider = ScanProvider()
    
    var body: some View {
        ScanView(scanProvider: scanProvider)
            .sheet(isPresented: $scanProvider.showSheet){
                VStack(alignment: .leading){
                    Text(scanProvider.text)
                        .font(.system(.body, design: .rounded))
                        .padding(.top, 20)
                        .padding(.horizontal, 20)
                    Spacer()
                }
                .presentationDragIndicator(.visible)
                .presentationDetents([.medium, .large])
            }
    }
}
