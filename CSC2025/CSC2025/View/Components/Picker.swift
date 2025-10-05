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
        VStack(alignment: .trailing) {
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
                VStack(alignment: .trailing, spacing: 5) {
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
