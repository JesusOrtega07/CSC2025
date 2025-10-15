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
    @Environment(\.dismiss) var dismiss
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano
                    .ignoresSafeArea()
                
                VStack{
                    WelcomeBubble(geometry: geo)
                        .padding(.leading, 10)
                    //                            .position(x: geo.size.width * 0.7, y: geo.size.height * 0.3)
                        .border(Color.white)
                    
                    HStack{
                        CustomButton(action: {
                            print("ola")
                        }, style: .image(imageName: "vocero", width: 50, height: 50))
                        .padding()
                        Spacer()
                    }
                    Spacer()
                    
                    RoundedRectangle(cornerRadius: 30)
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: geo.size.width * 1, maxHeight: geo.size.height * 0.7)
                        .ignoresSafeArea()
                        .overlay(
                            VStack{
                                ScrollView{
                                    LazyVStack{
                                        ForEach(chat.messages) { message in
                                            //ChatBubble(message: message)
                                            HuddleChatMessageComponent(content: "",
                                                                       petChatMessage: message ,
                                                                       color: .lila,
                                                                       user: "Test",
                                                                       senderLanguage: Language.english.rawValue,
                                                                       userMainLanguage: Language.spanish.rawValue
                                            )
                                            .frame(width: 400)
                                            .border(Color.blue)
                                        }
                                    }
                                }.border(Color.blue)
                                SearchBarComponent(
                                    searchText: ChatVM.messageText,
                                    action: {
                                        Task {
                                            try await chat.sendMessage(ChatVM.messageText)
                                            print(ChatVM.messageText)
                                            ChatVM.messageText = ""
                                        }
                                    },
                                    style: .withSend)
                                .padding()
                            }
                        )
                    
                    
                    //                    VStack{
                    //                        Spacer()
                    //                        Rectangle()
                    //                            .overlay(
                    //                                ZStack{
                    //                                    VStack{
                    //                                        ScrollView {
                    //                                            LazyVStack {
                    //                                                ForEach(chat.messages) { message in
                    //                                                    //ChatBubble(message: message)
                    //                                                    HuddleChatMessageComponent(content: "",petChatMessage: message , color: .lila, user: "Test", senderLanguage: Language.english.rawValue, userMainLanguage: Language.spanish.rawValue)
                    //                                                        .frame(width: .infinity, height: .infinity)
                    //                                                        .border(Color.blue)
                    //                                                }
                    //                                            }
                    //                                        }//.frame(width: geo.size.width * 1, height: geo.size.height * 0.74)
                    //                                        .border(Color.red)
                    //                                        SearchBarComponent(
                    //                                            searchText: ChatVM.messageText,
                    //                                            action: {
                    //                                                Task {
                    //                                                    try await chat.sendMessage(ChatVM.messageText)
                    //                                                    ChatVM.messageText = ""
                    //                                                }
                    //                                            },
                    //                                            style: .withSend)
                    //                                    }
                    //
                    //                                }
                    //                            )
                    //                            .foregroundColor(.white)
                    //                            .frame(width: geo.size.width * 1, height: geo.size.height * 0.76)
                    //                            .cornerRadius(geo.size.width * 0.09)
                    //                    }
                    
                    Spacer()
                    
                }.border(Color.red)
                
                
                //                ZStack {
                //                    Image("Burbuja")
                //                        .resizable()
                //                        .frame(width: 150, height: 150)
                //
                //                    Text("Bienvenido!\n Mi nombre es \(HostPetEnum.zayu.rawValue)")
                //                        .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.03))
                //                        .foregroundColor(.moradoMexicano)
                //                        .multilineTextAlignment(.center)
                //                        .frame(width: geo.size.width * 0.3, height: geo.size.height * 0.3)
                //                        .padding(.bottom, 15)
                //                    CustomButton(action: {
                //                        print("ola")
                //                    }, style: .image(imageName: "vocero", width: 50, height: 50))
                //                    .position(x: geo.size.width * 0.16 , y: geo.size.height * 0.73)
                //                    //.position(x: geo.size.width * 0.12, y: geo.size.height * 0.28)
                //                }
                //.position(x: geo.size.width * 0.45, y: geo.size.height * 0.05)
                
                //                VStack{
                //                    Spacer()
                //                    Rectangle()
                //                        .overlay(
                //                            ZStack{
                //                                VStack{
                //                                    ScrollView {
                //                                        LazyVStack {
                //                                            ForEach(chat.messages) { message in
                //                                                //ChatBubble(message: message)
                //                                                HuddleChatMessageComponent(content: "",petChatMessage: message , color: .lila, user: "Test", senderLanguage: Language.english.rawValue, userMainLanguage: Language.spanish.rawValue)
                //                                                    .frame(width: .infinity, height: .infinity)
                //                                                    .border(Color.blue)
                //                                            }
                //                                        }
                //                                    }//.frame(width: geo.size.width * 1, height: geo.size.height * 0.74)
                //                                    .border(Color.red)
                //                                    SearchBarComponent(
                //                                        searchText: ChatVM.messageText,
                //                                        action: {
                //                                            Task {
                //                                                try await chat.sendMessage(ChatVM.messageText)
                //                                                ChatVM.messageText = ""
                //                                            }
                //                                        },
                //                                        style: .withSend)
                //                                }
                //
                //                            }
                //                        )
                //                        .foregroundColor(.white)
                //                        .frame(width: geo.size.width * 1, height: geo.size.height * 0.76)
                //                        .cornerRadius(geo.size.width * 0.09)
                //                }
                //                .border(Color.blue)
                //                .frame(height: geo.size.height * 0.6)
                //                .position(x: geo.size.width * 0.5, y: geo.size.height * 0.7)
                //
                //                .position(x: geo.size.width * 0.5, y: geo.size.height * 0.99)
                //
                //                .border(Color.black)
                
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
