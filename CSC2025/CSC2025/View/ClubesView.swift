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
    @EnvironmentObject var messageManager: MessageManager 
    @StateObject private var viewModel: ClubesViewModel
    @State private var selectedGroup: GroupModel?
    @State private var showingExploreView = false

    init(userManager: UserManager, groupManager: GroupManager, messageManager: MessageManager) {
        _viewModel = StateObject(wrappedValue: ClubesViewModel(
            userManager: userManager,
            groupManager: groupManager,
            messageManager: messageManager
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
                            showingExploreView = true
                        },
                        layoutStyle: .horizontalScroll
                    )
                    .padding(.bottom, 20)
                    
                    Rectangle()
                        .overlay(
                            VStack(spacing: 40) {
                                SearchBarComponent()
                                    .padding(.top, 30)
                                HorizontalGroupsScrollView(
                                    userGroups: viewModel.userGroups,
                                    onExploreGroups: {
                                        showingExploreView = true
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
        }
        .fullScreenCover(isPresented: $showingExploreView) {
            ExploreGroupsView(
                groupManager: groupManager,
                userManager: userManager,
                messageManager: messageManager
            )
        }
    }
}

#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let messageManager = MessageManager(userManager: userManager)
    
    let _ = userManager.login(email: "ana@matchup.com", password: "password123")
    
    return ClubesView(
        userManager: userManager,
        groupManager: groupManager,
        messageManager: messageManager
    )
    .environmentObject(userManager)
    .environmentObject(groupManager)
    .environmentObject(messageManager)
}
