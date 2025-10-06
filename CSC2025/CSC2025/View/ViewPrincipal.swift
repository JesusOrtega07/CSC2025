//
//  ViewPrincipal.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//

import SwiftUI

struct ViewPrincipal: View {
    @State private var username = "Andy"
    @State private var userImage = "Español"
    @EnvironmentObject var languageManager: LanguageManager
    
    var body: some View {
        GeometryReader {geo in
            ZStack{
                    CustomUserProfile(
                        style: .welcomeCard(
                            username: username,
                            borderColor: .green,
                            textSize: 18,
                            imageName:userImage
                        )
                    )
                    
                VStack {
                    HStack {
                        Spacer()
                        LanguagePicker(selectedLanguage: $languageManager.selectedIdioma)
                            .padding(.trailing, geo.size.width * 0.23)
                            .padding(.top, geo.size.height * 0)
                    }
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    ViewPrincipal()
        .environmentObject(LanguageManager())
}
