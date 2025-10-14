//
//  ChatView.swift
//  CSC2025
//
//  Created by Dan Figueroa on 09/10/25.
//
import SwiftUI

struct ChatView: View {
    @StateObject private var chat = PetChatFeature()
    @ObservedObject var ChatVM = ChatViewModel()
    @Environment(\.dismiss) var dismiss
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano
                    .ignoresSafeArea()
                Logo(
                    style: .vertical(
                        imageName: "mascotaMex",
                        title: "Zayu",
                        imageWidth: geo.size.width * 0.7,
                        imageHeight: geo.size.height * 0.38,
                        fontSize: geo.size.width * 0.085,
                        spacing: geo.size.height * -0.10,
                        titleColor: .white,
                        shadowEnabled: true,
                        animationEnabled: true,
                        alignment: .center
                    )
                ).position(x: geo.size.width * 0.75, y: geo.size.height * 0.156)
                
                ZStack {
                    Image("Burbuja")
                        .resizable()
                        .frame(width: 150, height: 150)
                    
                    Text("Bienvenido!\n Mi nombre es \(HostPetEnum.zayu.rawValue)")
                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.03))
                        .foregroundColor(.moradoMexicano)
                        .multilineTextAlignment(.center)
                        .frame(width: geo.size.width * 0.3, height: geo.size.height * 0.3)
                        .padding(.bottom, 15)
                }
                .position(x: geo.size.width * 0.45, y: geo.size.height * 0.05)
                
                CustomButton(action: {
                    print("ola")
                }, style: .image(imageName: "vocero", width: 50, height: 50))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.28)
                Rectangle()
                    .overlay(
                        
                        ZStack{
                            VStack{
                                ScrollView {
                                    LazyVStack {
                                        ForEach(chat.messages) { message in
                                            ChatBubble(message: message)
//                                            HuddleChatMessageComponent(content: message.content, color: .lila, user: "memoji4", senderLanguage: "Spanish", userMainLanguage: "English")
                                            
                                        }
                                    }
                                }
                            }
                            
                            HStack {
                                SearchBarComponent(style: .withSend)
                                
                            }.position(x: geo.size.width * 0.5, y: geo.size.height * 0.67)
                        }
                )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.76)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.7)

                CustomButton(action: {
                    dismiss()
                }, style: .image(imageName: "Bbalon", width:geo.size.width * 0.15, height: geo.size.height * 0.15))
                .position(x: geo.size.width * 0.12, y: geo.size.height * 0.04)
            }
        }
        
    }
}

#Preview {
    ChatView()
}
