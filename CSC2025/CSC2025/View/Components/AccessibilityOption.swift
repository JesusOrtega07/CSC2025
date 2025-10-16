//  AccessibilityOption.swift
//  CSC2025
//
//  Created by Dan Figueroa on 05/10/25.
//
import SwiftUI

struct AccessibilityOption: View {
    let imageName: String?
    let key: String
    @Binding var isOn: Bool
    @EnvironmentObject var languageManager: LanguageManager
    private let isSystemImage: Bool
    
    init(systemImageName: String, key: String, isOn: Binding<Bool>) {
        self.imageName = systemImageName
        self.key = key
        self._isOn = isOn
        self.isSystemImage = true
    }
    
    init(imageName: String, key: String, isOn: Binding<Bool>) {
        self.imageName = imageName
        self.key = key
        self._isOn = isOn
        self.isSystemImage = false
    }
    
    var body: some View {
        HStack(alignment: .top) {
            if let imageName = imageName {
                if isSystemImage {
                    Image(systemName: imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundColor(.black)
                        .padding(.leading, 8)
                } else {
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundColor(.black)
                        .padding(.leading, 8)
                }
            }
            
            Text(infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones[key] ?? key)
                .foregroundColor(.black)
                .font(.system(size: 14, weight: .medium))
                .padding(.leading, imageName == nil ? 12 : 4)
                .lineLimit(nil)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            
            Spacer()
          
            Toggle("", isOn: $isOn)
                .labelsHidden()
        }
        .padding()
        .background(Color.gray.opacity(0.3))
        .cornerRadius(12)
        .animation(nil, value: isOn)
    }
}
