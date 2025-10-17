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
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    @State private var text: String = ""
    
    @State private var showingJoinRequest = false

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
                ZStack {
                    VStack(spacing: 0) {
                        Text("Conectate con los tuyos")
                            .font(.custom(FontUtility.semiBold.name, size: 30))
                            .foregroundColor(.white)
                            .padding(.trailing, 60)
                            .multilineTextAlignment(.center)
                            .padding(.top, 20)
                            .accessibilityAddTraits(.isHeader)
                            .accessibilityLabel("Conéctate con los tuyos")
                            .accessibilityFocused($isScreenFocused)
                        
                        HorizontalGroupsScrollView(
                            userGroups: viewModel.userGroups,
                            onExploreGroups: {
                                showingExploreView = true
                            },
                            layoutStyle: .horizontalScroll
                        )
                        .padding(.bottom, 20)
                        .accessibilityLabel("Grupos destacados")
                        .accessibilityHint("Desliza horizontalmente para ver tus grupos")
                        
                        Rectangle()
                            .overlay(
                                VStack(spacing: 40) {
                                    SearchBarComponent( searchText: $text, action: {})
                                        .padding(.top, 30)
                                        .accessibilityLabel("Buscar grupos")
                                        .accessibilityHint("Busca grupos por nombre o características")
                                    HorizontalGroupsScrollView(
                                        userGroups: viewModel.userGroups,
                                        onExploreGroups: {
                                            showingExploreView = true
                                        },
                                        layoutStyle: .verticalScroll
                                    )
                                    .accessibilityLabel("Lista completa de tus grupos")
                                    .accessibilityHint("Desliza verticalmente para ver todos tus grupos")
                                    Spacer()
                                }
                            )
                            .foregroundColor(.white)
                            .frame(width: geo.size.width * 1, height: geo.size.height * 0.76)
                            .cornerRadius(geo.size.width * 0.09)
                            .position(x: geo.size.width * 0.5, y: geo.size.height * 0.38)
                            .accessibilityElement(children: .contain)
                    }
                }
            }
            .onAppear {
                guard !hasAnnounced else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    isScreenFocused = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                        let mensaje = viewModel.userGroups.isEmpty
                            ? "Pantalla de clubes. Aún no tienes grupos. Explora y únete a grupos para conectar con personas"
                            : "Pantalla de clubes. Tienes \(viewModel.userGroups.count) grupos. Desliza para explorar tus grupos y conectar con personas"
                        UIAccessibility.post(
                            notification: .announcement,
                            argument: mensaje
                        )
                        hasAnnounced = true
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            showJoinRequest()
                        }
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
        .sheet(isPresented: $showingJoinRequest) {
            if let targetGroup = groupManager.groups.first(where: { $0.name == "Apoyo Visual México" }),
               let meliza = userManager.defaultUsers.first(where: { $0.name == "Meliza" }) {
                GroupJoinRequestView(
                    group: targetGroup,
                    requestingUser: meliza
                )
            }
        }
    }
    
    private func showJoinRequest() {
        showingJoinRequest = true
    }
}

#Preview {
    let userManager = UserManager()
    let groupManager = GroupManager(userManager: userManager)
    let messageManager = MessageManager(userManager: userManager)
    
    let _ = userManager.login(email: "Dan@matchup.com", password: "123")
    
    return ClubesView(
        userManager: userManager,
        groupManager: groupManager,
        messageManager: messageManager
    )
    .environmentObject(userManager)
    .environmentObject(groupManager)
    .environmentObject(messageManager)
}
