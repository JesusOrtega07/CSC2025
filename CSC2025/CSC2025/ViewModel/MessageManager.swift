//
//  MessageManager.swift
//  CSC2025
//

import Foundation
internal import Combine

class MessageManager: ObservableObject {
    @Published var messages: [String: [Message]] = [:]
    
    private let userManager: UserManager
    
    init(userManager: UserManager) {
        self.userManager = userManager
        setupDefaultMessages()
    }
    
    private func setupDefaultMessages() {
        let defaultUsers = userManager.defaultUsers
    
        let grupo1Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[0],
                text: "¡Hola a todos! Bienvenidos al grupo de apoyo visual",
                timestamp: Date().addingTimeInterval(-86400 * 2)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[6],
                text: "Gracias por crear el grupo. ¿Alguien conoce apps accesibles?",
                timestamp: Date().addingTimeInterval(-86400 * 1.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[2],
                text: "VoiceOver funciona muy bien en iOS, lo recomiendo",
                timestamp: Date().addingTimeInterval(-86400 * 1)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[0],
                text: "Sí, VoiceOver es excelente. También TalkBack para Android",
                timestamp: Date().addingTimeInterval(-43200 * 1)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[6],
                text: "¿Han probado Be My Eyes? Es muy útil para asistencia remota",
                timestamp: Date().addingTimeInterval(-3600 * 6)
            )
        ]
       
        let grupo2Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[3],
                text: "Welcome everyone to our cultural exchange!",
                timestamp: Date().addingTimeInterval(-86400 * 3)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[4],
                text: "Bonjour! Je suis ravi de pratiquer le français avec vous",
                timestamp: Date().addingTimeInterval(-86400 * 2.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[5],
                text: "Olá! Podemos praticar português e espanhol também",
                timestamp: Date().addingTimeInterval(-86400 * 2)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[1],
                text: "Me encanta aprender sobre diferentes culturas",
                timestamp: Date().addingTimeInterval(-86400 * 1.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[3],
                text: "Let's share traditional foods from our countries!",
                timestamp: Date().addingTimeInterval(-86400 * 1)
            )
        ]
        
        let grupo3Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[2],
                text: "Hola grupo, ¿conocen lugares accesibles en el centro?",
                timestamp: Date().addingTimeInterval(-86400 * 4)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[6],
                text: "El nuevo centro comercial tiene rampas y ascensores amplios",
                timestamp: Date().addingTimeInterval(-86400 * 3.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[0],
                text: "La biblioteca municipal también es muy accesible",
                timestamp: Date().addingTimeInterval(-86400 * 3)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[1],
                text: "¿Alguien ha usado el transporte público adaptado?",
                timestamp: Date().addingTimeInterval(-86400 * 2.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[2],
                text: "Sí, los autobuses de la ruta 5 tienen plataforma baja",
                timestamp: Date().addingTimeInterval(-86400 * 2)
            )
        ]
        
        let grupo4Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[4],
                text: "Bienvenue à tous! Commençons par nous présenter en français.",
                timestamp: Date().addingTimeInterval(-86400 * 4)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[10],
                text: "Je suis Pierre, enchanté! J'habite à Paris depuis 5 ans.",
                timestamp: Date().addingTimeInterval(-86400 * 3.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[14],
                text: "Moi c'est Claire! Je peux vous aider avec la prononciation.",
                timestamp: Date().addingTimeInterval(-86400 * 3)
            )
        ]
        
        // Grupo 5: Chinos Cooking Lovers (3 mensajes nuevos)
        let grupo5Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[6],
                text: "大家好！欢迎来到中国美食爱好者群组",
                timestamp: Date().addingTimeInterval(-86400 * 2)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[9],
                text: "我喜欢做宫保鸡丁，有人想学吗？",
                timestamp: Date().addingTimeInterval(-86400 * 1.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[1],
                text: "我想学做饺子，有什么建议吗？",
                timestamp: Date().addingTimeInterval(-86400 * 1)
            )
        ]
        
        let grupo6Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[5],
                text: "Olá! Vamos praticar português juntos?",
                timestamp: Date().addingTimeInterval(-86400 * 5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[13],
                text: "Oi! Sou o Antonio, de Lisboa. Como estão todos?",
                timestamp: Date().addingTimeInterval(-86400 * 4.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[8],
                text: "Estou aprendendo português. Podem falar mais devagar?",
                timestamp: Date().addingTimeInterval(-86400 * 4)
            )
        ]

        // Grupo 7: Tech Accessibility (3 mensajes nuevos)
        let grupo7Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[8],
                text: "Let's share the most useful accessibility apps we've found!",
                timestamp: Date().addingTimeInterval(-86400 * 6)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[0],
                text: "I recommend Voice Dream Reader for text-to-speech",
                timestamp: Date().addingTimeInterval(-86400 * 5.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[12],
                text: "Has anyone tried Seeing AI from Microsoft? It's amazing!",
                timestamp: Date().addingTimeInterval(-86400 * 5)
            )
        ]
        
        let grupo8Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[2],
                text: "¿Alguien conoce algún equipo de basquetbol adaptado en la ciudad?",
                timestamp: Date().addingTimeInterval(-86400 * 3)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[7],
                text: "Sí, en el polideportivo norte tienen equipo los sábados",
                timestamp: Date().addingTimeInterval(-86400 * 2.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[11],
                text: "Yo juego tenis adaptado, ¿alguien se quiere unir?",
                timestamp: Date().addingTimeInterval(-86400 * 2)
            )
        ]
        
        let grupo9Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[14],
                text: "L'art peut être une thérapie merveilleuse. Partageons nos expériences!",
                timestamp: Date().addingTimeInterval(-86400 * 2)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[0],
                text: "I use mouth painting as my creative outlet",
                timestamp: Date().addingTimeInterval(-86400 * 1.5)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[4],
                text: "La musique m'aide beaucoup. Je joue du piano adapté",
                timestamp: Date().addingTimeInterval(-86400 * 1)
            )
        ]
        
        let grupo10Messages = [
            Message(
                groupId: UUID(),
                sender: defaultUsers[12],
                text: "Just returned from an amazing accessible trip to Rome!",
                timestamp: Date().addingTimeInterval(-86400 * 1)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[2],
                text: "That's awesome! How was the accessibility in Rome?",
                timestamp: Date().addingTimeInterval(-86400 * 0.8)
            ),
            Message(
                groupId: UUID(),
                sender: defaultUsers[6],
                text: "I'm planning a trip to Japan. Any accessibility tips?",
                timestamp: Date().addingTimeInterval(-86400 * 0.6)
            )
        ]
        
        messages["Apoyo Visual México"] = grupo1Messages
        messages["Cultural Exchange Friends"] = grupo2Messages
        messages["Movilidad Accesible"] = grupo3Messages
        messages["French Language Practice"] = grupo4Messages
        messages["Chinos Cooking Lovers"] = grupo5Messages
        messages["Portuguese Speakers Club"] = grupo6Messages
        messages["Tech Accessibility"] = grupo7Messages
        messages["Deporte Adaptado"] = grupo8Messages
        messages["Art and Disability"] = grupo9Messages
        messages["Travel with Disabilities"] = grupo10Messages
    }
    
    func getMessages(for groupName: String) -> [Message] {
        return messages[groupName]?.sorted { $0.timestamp < $1.timestamp } ?? []
    }
    
    func sendMessage(to groupName: String, text: String, sender: User) {
        let newMessage = Message(
            groupId: UUID(),
            sender: sender,
            text: text,
            timestamp: Date()
        )
        
        if messages[groupName] == nil {
            messages[groupName] = []
        }
        
        messages[groupName]?.append(newMessage)
    }
    
    func getLastMessage(for groupName: String) -> Message? {
        return getMessages(for: groupName).last
    }
}
