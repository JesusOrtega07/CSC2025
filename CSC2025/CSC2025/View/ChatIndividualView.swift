//
//  ChatIndividualView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//
import SwiftUI

struct ChatIndividualView: View {
    @StateObject private var viewModel: ChatIndividualViewModel
    @Environment(\.presentationMode) var presentationMode
    
    init(group: GroupModel? = nil) {
        _viewModel = StateObject(wrappedValue: ChatIndividualViewModel(group: group))
    }
    
    var body: some View {
        BackgroundView(imageName: "fondoMex") { geo in
            VStack() {
                headerView
                    .padding(.trailing,30)
                
                Rectangle()
                    .overlay(
                        VStack(spacing: 40) {
                            chatContentView
                        }
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.90)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.50)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(leading: backButton)
    }
    
    private var headerView: some View {
        HStack(spacing: 12) {
            GroupProfilePicture(
                members: viewModel.memberImages,
                size: 55
            )
            .glassEffect()
            Text(viewModel.groupName)
                .font(.custom(FontUtility.semiBold.name, size: 24))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
        
    }
    
    private var chatContentView: some View {
        VStack {
           
        }
    }
    
    private var backButton: some View {
        Button(action: {
            presentationMode.wrappedValue.dismiss()
        }) {
            HStack {
                Image(systemName: "Bbalon")
                    .foregroundColor(.white)
                Text("Atrás")
                    .foregroundColor(.white)
                    .font(.custom(FontUtility.medium.name, size: 16))
            }
        }
    }
}

#Preview {
    let sampleUser = User(
        name: "Ana",
        profileIconName: "user4",
        email: "ana@matchup.com",
        password: "password123",
        hasDisability: true,
        nationality: .mexican,
        disabilities: [.visual],
        language: .spanish,
        coordenadas: (14.8768616736667, -92.25861461636524)
    )
    
    let sampleGroup = GroupModel(
        name: "Huaceleros Tap",
        creator: sampleUser,
        creationDate: Date(),
        members: [sampleUser, sampleUser, sampleUser],
        description: "Grupo de ejemplo",
        comments: [],
        language: .spanish,
        nationality: .mexican,
        groupIconName: "groupIcon"
    )
    
    ChatIndividualView(group: sampleGroup)
}
