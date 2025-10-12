//
//  Picker.swift
//  CSC2025
//
//  Created by Dan Figueroa on 05/10/25.
import SwiftUI

struct LanguagePicker: View {
    @Binding var selectedLanguage: IdiomasEnum
    @State private var expanded: Bool = false
    
    var body: some View {
        VStack(alignment: .center) {
            Button(action: { withAnimation { expanded.toggle() } }) {
                VStack(spacing: 5) {
                    Image(selectedLanguage.imageName)
                        .resizable()
                        .frame(width: 30, height: 30)
                        .cornerRadius(3)
                    Text(selectedLanguage.rawValue)
                        .foregroundColor(.black)
                        .bold()
                    Image(systemName: expanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.black)
                        .font(.system(size: 12, weight: .bold))
                }
                .padding(5)
                .cornerRadius(8)
            }
            
            if expanded {
                VStack(alignment: .center, spacing: 5) {
                    ForEach(IdiomasEnum.allCases, id: \.self) { lang in
                        Button(action: {
                            selectedLanguage = lang
                            withAnimation { expanded = false }
                        }) {
                            VStack(spacing: 5) {
                                Image(lang.imageName)
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .cornerRadius(3)
                                Text(lang.rawValue)
                                    .foregroundColor(.black)
                                    .bold()
                            }
                            .padding(5)
                        }
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }
}

import SwiftUI

struct ImagePickerComponent: View {
    @Binding var selectImage: String
    let availableImages: [String]
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Text("Selecciona una foto")
                .font(.custom("Gagalin", size: 28))
                .foregroundColor(.lila)
                .padding()
            
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    ForEach(availableImages, id: \.self) { imageName in
                        Button(action: {
                            selectImage = imageName
                            dismiss()
                        }) {
                            roundedImageComponent(imageName: imageName)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
        }
        .frame(minWidth: 0, minHeight: 0)
        .background(Color.white)
    }
}

#Preview {
    @Previewable @State var selectedImage = "user1"
  
    let sampleImages = ["user1", "user2", "user3", "user4", "user5", "user6"]
    
    return ImagePickerComponent(
        selectImage: $selectedImage,
        availableImages: sampleImages
    )
}


