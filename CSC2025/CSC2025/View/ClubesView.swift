//
//  ClubesView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.


import SwiftUI

struct ClubesView: View {
    @StateObject private var viewModel: ClubesViewModel
    

    init(userManager: UserManager, groupManager: GroupManager) {
        _viewModel = StateObject(wrappedValue: ClubesViewModel(
            userManager: userManager,
            groupManager: groupManager
        ))
    }
    
    var body: some View {
        BackgroundView(imageName: "fondoMex") { geo in
            VStack {
                Text("Conectate con los tuyos")
                    .font(.custom(FontUtility.semiBold.name, size: 30))
                    .foregroundColor(.white)
                    .padding(.trailing, 60)
                    .multilineTextAlignment(.center)
                    .padding(.top, 20)
                
               
                HorizontalGroupsScrollView(
                    userGroups: viewModel.userGroups,
                    onExploreGroups: {
                        viewModel.exploreGroups()
                    }
                )
                .padding(.bottom, 100)
                
                Rectangle()
                    .overlay(
                        SearchBarComponent()
                            .padding(.bottom, geo.size.height * 0.65)
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.76)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.25)
            }
        }
        .sheet(isPresented: $viewModel.showingExplore) {
            Text("ola")
        }
    }
}

#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    
    let _ = userManager.login(email: "ana@matchup.com", password: "password123")
    
    return ClubesView(
        userManager: userManager,
        groupManager: groupManager
    )
}
