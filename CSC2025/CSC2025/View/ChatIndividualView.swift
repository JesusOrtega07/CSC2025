//
//  ChatIndividualView.swift
//  CSC2025
//

import SwiftUI

struct ChatIndividualView: View {
    @StateObject private var viewModel: ChatIndividualViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var scrollToBottom: UUID?
    
    init(group: GroupModel, messageManager: MessageManager, userManager: UserManager) {
        _viewModel = StateObject(wrappedValue: ChatIndividualViewModel(
            group: group,
            messageManager: messageManager,
            userManager: userManager
        ))
    }
    
    var body: some View {
        BackgroundView(imageName: "fondoMex") { geo in
            VStack(spacing: 10) {
                headerView
                    .padding(.trailing, geo.size.height * 0.025)

                if viewModel.messages.isEmpty {
                    VStack {
                        Text("No hay mensajes en este grupo")
                            .foregroundColor(.gray)
                            .padding()
                        Text("Grupo: \(viewModel.groupName)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Rectangle()
                    .overlay(
                        VStack(spacing: 0) {
                            chatMessagesView
                            messageInputView
                        }
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.93)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.48)
            }.padding(.top,20)
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(leading: backButton)
        .onAppear {
            viewModel.loadMessages()
        }
        .fullScreenCover(isPresented: $viewModel.showVideoCall) {
            VideoLlamada(groupName: viewModel.groupName)
                .onDisappear {
                    viewModel.closeVideoCall()
                }
        }
    }
    
    private var headerView: some View {
        HStack(spacing:25) {
            HStack(spacing: 12) {
                GroupProfilePicture(
                    members: viewModel.memberImages,
                    size: 50
                )
                .glassEffect()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.groupName)
                        .font(.custom(FontUtility.semiBold.name, size: 18))
                        .foregroundColor(.white)
                    
                    Text("\(viewModel.messages.count) mensajes • \(viewModel.memberImages.count) miembros")
                        .font(.custom(FontUtility.regular.name, size: 12))
                        .foregroundColor(.white.opacity(0.8))
                }
            }
            
            HStack(spacing: 12) {
                CustomButton(action: {
                }, style: .smallImage(imageName: "llamada", width: 20, height: 30))
                .padding(.horizontal,10)
                .glassEffect()
                
                CustomButton(action: {
                    viewModel.startVideoCall()
                }, style: .smallImage(imageName: "videollamada", width: 20, height: 30))
                .padding(.horizontal,10)
                .glassEffect()
            }
        }
    }
    
    private var chatMessagesView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.messages) { message in
                        MessageBubble(
                            message: message,
                            isCurrentUser: message.sender.id == viewModel.currentUser?.id,
                            formattedTime: viewModel.formatTime(message.timestamp)
                        )
                        .id(message.id)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .onAppear {
                scrollToLastMessage(proxy: proxy)
            }
            .onChange(of: viewModel.messages.count) { _ in
                scrollToLastMessage(proxy: proxy)
            }
        }
    }
    
    private var messageInputView: some View {
        HStack(spacing: 12) {
            TextField("Escribe un mensaje...", text: $viewModel.newMessageText)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .font(.custom(FontUtility.regular.name, size: 16))
                .onSubmit {
                    viewModel.sendMessage()
                }
            
            Button(action: {
                viewModel.sendMessage()
            }) {
                Image(systemName: "paperplane.fill")
                    .font(.system(size: 20))
                    .foregroundColor(.white)
                    .padding(10)
                    .background(viewModel.newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? Color.gray : Color.blue)
                    .clipShape(Circle())
            }
            .disabled(viewModel.newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.gray.opacity(0.1))
    }
    
    private var backButton: some View {
        Button(action: {
            presentationMode.wrappedValue.dismiss()
        }) {
            HStack {
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
                Text("Atrás")
                    .foregroundColor(.white)
                    .font(.custom(FontUtility.medium.name, size: 16))
            }
        }
    }
    
    private func scrollToLastMessage(proxy: ScrollViewProxy) {
        if let lastMessage = viewModel.messages.last {
            withAnimation {
                proxy.scrollTo(lastMessage.id, anchor: .bottom)
            }
        }
    }
}

struct MessageBubble: View {
    let message: Message
    let isCurrentUser: Bool
    let formattedTime: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            if !isCurrentUser {
                UserProfilePicture(
                    user: message.sender,
                    size: 40
                )
            }
            
            VStack(alignment: isCurrentUser ? .trailing : .leading, spacing: 4) {
                if !isCurrentUser {
                    Text(message.sender.name)
                        .font(.custom(FontUtility.medium.name, size: 12))
                        .foregroundColor(.gray)
                }
                
                HStack(alignment: .bottom, spacing: 8) {
                    if isCurrentUser {
                        Text(formattedTime)
                            .font(.custom(FontUtility.regular.name, size: 10))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    
                    Text(message.text)
                        .font(.custom(FontUtility.regular.name, size: 16))
                        .foregroundColor(isCurrentUser ? .white : .black)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(isCurrentUser ? Color.blue : Color.gray.opacity(0.2))
                        .cornerRadius(12)
                    
                    if !isCurrentUser {
                        Text(formattedTime)
                            .font(.custom(FontUtility.regular.name, size: 10))
                            .foregroundColor(.gray)
                    }
                }
            }
            
            if isCurrentUser {
                UserProfilePicture(
                    user: message.sender,
                    size: 40
                )
            }
        }
        .padding(.horizontal, 4)
    }
}

struct UserProfilePicture: View {
    let user: User
    let size: CGFloat
    
    var body: some View {
        Image(user.profileIconName)
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(Color.white, lineWidth: 2)
            )
    }
}

struct ChatIndividualView_Previews: PreviewProvider {
    static var previews: some View {
        let userManager = UserManager()
        let groupManager = GroupManager(userManager: userManager)
        let messageManager = MessageManager(userManager: userManager)
        let _ = userManager.login(email: "ana@matchup.com", password: "password123")
        
        if let group = groupManager.groups.first {
            NavigationView {
                ChatIndividualView(
                    group: group,
                    messageManager: messageManager,
                    userManager: userManager
                )
            }
        } else {
            Text("No hay grupos disponibles")
        }
    }
}
