//
//  ChatView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//
import SwiftUI

private struct WelcomeBubble: View {
    let geometry: GeometryProxy
    
    var body: some View {
        ZStack {
            Image("Burbuja")
                .resizable()
                .frame(width: 150, height: 150)
            
            Text("Bienvenido!\n Mi nombre es \(HostPetEnum.zayu.rawValue)")
                .font(.custom(FontUtility.rammetto.name, size: geometry.size.width * 0.03))
                .foregroundColor(.moradoMexicano)
                .multilineTextAlignment(.center)
                .frame(width: geometry.size.width * 0.3, height: geometry.size.height * 0.3)
                .padding(.bottom, 15)
            Logo(
                style: .vertical(
                    imageName: "mascotaMex",
                    title: "Zayu",
                    imageWidth: geometry.size.width * 0.7,
                    imageHeight: geometry.size.height * 0.38,
                    fontSize: geometry.size.width * 0.085,
                    spacing: geometry.size.height * -0.10,
                    titleColor: .white,
                    shadowEnabled: true,
                    animationEnabled: true,
                    alignment: .center
                )
            ).offset(x: geometry.size.width * 0.3, y: geometry.size.height * 0.1)
        }
    }
}

struct ChatView: View {
    @StateObject private var chat = PetChatFeature()
    @ObservedObject var ChatVM = ChatViewModel()
    @State var messegeContent: String = ""
    @Environment(\.dismiss) var dismiss
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano
                    .ignoresSafeArea()
                
                VStack{
                    VStack{
                        WelcomeBubble(geometry: geo)
                            .padding(.leading, 10)
                        //                            .position(x: geo.size.width * 0.7, y: geo.size.height * 0.3)
                        
                        HStack{
                            CustomButton(action: {
                                print("ola")
                            }, style: .image(imageName: "vocero", width: 50, height: 50))
                            .padding(.bottom)
                            .padding(.leading)
                            Spacer()
                        }
                    }
                    .frame(height: 350)
                    Spacer()
                    
                    RoundedRectangle(cornerRadius: 30)
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: geo.size.width * 1, maxHeight: geo.size.height * 0.7)
                        .ignoresSafeArea()
                        .overlay(
                            VStack{
                                ScrollViewReader { proxy in
                                    ScrollView {
                                        LazyVStack {
                                            ForEach(chat.messages) { message in
                                                HuddleChatMessageComponent(
                                                    content: "",
                                                    petChatMessage: message,
                                                    color: .lila,
                                                    user: "Test",
                                                    senderLanguage: Language.english.displayName,
                                                    userMainLanguage: Language.spanish.displayName
                                                )
                                                .frame(maxWidth: geo.size.width * 0.85, alignment: .leading)
                                                .id(message.id)
                                            }
                                        }
                                    }
                                    .onChange(of: chat.messages.count) { _, _ in
                                        if let lastMessage = chat.messages.last {
                                            withAnimation {
                                                proxy.scrollTo(lastMessage.id, anchor: .bottom)
                                            }
                                        }
                                    }
                                }
                                SearchBarComponent(
                                    searchText: $messegeContent,
                                    action: {
                                        Task {
                                            try await chat.sendMessage(messegeContent)
                                            print("Text \(messegeContent)")
                                            messegeContent = ""
                                        }
                                    },
                                    style: .withSend)
                                .padding()
                            }
                        )
                    Spacer()
                    
                }
                
                CustomButton(action: {
                    dismiss()
                }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.08)
            }.ignoresSafeArea()
        }
        
    }
}

#Preview {
    ChatView()
}
