//
//  CaptureView.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 14/10/25.
//

import SwiftUI


// MARK: - CaptureView
// MARK: - CaptureView
struct CaptureView: View {
    @StateObject var scanProvider = ScanProvider()
    
    var body: some View {
        ScanView(scanProvider: scanProvider)
            .sheet(isPresented: $scanProvider.showSheet) {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Título del texto original
                    Text("Texto original")
                        .font(.headline)
                        .padding(.horizontal, 20)
                    
                    ScrollView {
                        Text(scanProvider.text)
                            .font(.system(.body, design: .rounded))
                            .padding(.horizontal, 20)
                    }
                    
                    Divider()
                        .padding(.horizontal, 20)
                    
                    // Título de la traducción
                    Text("Traducción")
                        .font(.headline)
                        .padding(.horizontal, 20)
                    
                    ScrollView {
                        if let translated = scanProvider.translatedText, !translated.isEmpty {
                            Text(translated)
                                .font(.system(.body, design: .rounded))
                                .padding(.horizontal, 20)
                        } else {
                            Text("Traduciendo...")
                                .foregroundColor(.gray)
                                .italic()
                                .padding(.horizontal, 20)
                        }
                    }
                    
                    Spacer()
                }
                .presentationDragIndicator(.visible)
                .presentationDetents([.medium, .large])
            }
    }
}
