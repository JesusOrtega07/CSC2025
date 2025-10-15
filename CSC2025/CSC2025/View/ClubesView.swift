//
//  ClubesView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import SwiftUI

struct ClubesView: View {
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var groupManager: GroupManager
    @StateObject private var viewModel: ClubesViewModel
    @State private var selectedGroup: GroupModel?
    @State private var text: String = ""

    init(userManager: UserManager, groupManager: GroupManager) {
        _viewModel = StateObject(wrappedValue: ClubesViewModel(
            userManager: userManager,
            groupManager: groupManager
        ))
    }
    
    var body: some View {
        NavigationView {
            BackgroundView(imageName: "fondoMex") { geo in
                VStack(spacing: 0) {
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
                        },
                        layoutStyle: .horizontalScroll
                    )
                    .padding(.bottom, 20)
                    
                    Rectangle()
                        .overlay(
                            VStack(spacing: 40) {
                                SearchBarComponent( searchText: $text, action: {})
                                    .padding(.top, 30)
                                HorizontalGroupsScrollView(
                                    userGroups: viewModel.userGroups,
                                    onExploreGroups: {
                                        viewModel.exploreGroups()
                                    },
                                    layoutStyle: .verticalScroll
                                )
                                Spacer()
                            }
                        )
                        .foregroundColor(.white)
                        .frame(width: geo.size.width * 1, height: geo.size.height * 0.76)
                        .cornerRadius(geo.size.width * 0.09)
                        .position(x: geo.size.width * 0.5, y: geo.size.height * 0.38)
                }
            }
            .sheet(isPresented: $viewModel.showingExplore) {
                ExploreGroupsView(
                    groupManager: viewModel.groupManager,
                    userManager: viewModel.userManager
                ).presentationDetents([.fraction(0.72)])
            }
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
    .environmentObject(userManager)
    .environmentObject(groupManager)
}
