//  GroupManager.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//
import Foundation
internal import Combine

class GroupManager: ObservableObject {
    @Published var groups: [GroupModel] = []
    var userManager: UserManager
    
    init(userManager: UserManager) {
        self.userManager = userManager
        setupDefaultGroups()
    }
    
    func updateUserManager(_ newUserManager: UserManager) {
        self.userManager = newUserManager
    }
    
    private func setupDefaultGroups() {
        let defaultUsers = userManager.defaultUsers
        
        let grupo1 = GroupModel(
            name: "Apoyo Visual México",
            creator: defaultUsers[0],
            creationDate: Date().addingTimeInterval(-86400 * 7),
            members: [defaultUsers[0], defaultUsers[6], defaultUsers[2]],
            description: "Grupo de apoyo para personas con discapacidad visual. Compartimos experiencias, tips y recursos útiles.",
            comments: [
                Comment(
                    user: defaultUsers[0],
                    text: "¡Bienvenidos al grupo! Empecemos compartiendo nuestras experiencias.",
                    timestamp: Date().addingTimeInterval(-86400 * 6)
                ),
                Comment(
                    user: defaultUsers[6],
                    text: "Gracias por crear el grupo. Tengo algunas apps útiles para recomendar.",
                    timestamp: Date().addingTimeInterval(-86400 * 5)
                )
            ],
            language: .spanish,
            nationality: .mexican,
            groupIconName: "group_visual",
            coordenadas: (14.8768, -92.2586)
        )
        
        let grupo2 = GroupModel(
            name: "Cultural Exchange Friends",
            creator: defaultUsers[3],
            creationDate: Date().addingTimeInterval(-86400 * 3),
            members: [defaultUsers[3], defaultUsers[4], defaultUsers[5], defaultUsers[1]],
            description: "Intercambio cultural entre diferentes nacionalidades. Practicamos idiomas y conocemos nuevas culturas.",
            comments: [
                Comment(
                    user: defaultUsers[3],
                    text: "Welcome everyone! Feel free to share about your culture and language.",
                    timestamp: Date().addingTimeInterval(-86400 * 3)
                ),
                Comment(
                    user: defaultUsers[4],
                    text: "Bonjour! Je suis heureuse de participer à cet échange culturel.",
                    timestamp: Date().addingTimeInterval(-86400 * 2)
                ),
                Comment(
                    user: defaultUsers[5],
                    text: "Olá! Podemos praticar português e espanhol juntos!",
                    timestamp: Date().addingTimeInterval(-86400 * 1)
                )
            ],
            language: .english,
            nationality: .american,
            groupIconName: "group_cultural",
            coordenadas: (14.8820, -92.2630)
        )
        
        let grupo3 = GroupModel(
            name: "Movilidad Accesible",
            creator: defaultUsers[2],
            creationDate: Date().addingTimeInterval(-86400 * 1),
            members: [defaultUsers[2], defaultUsers[6], defaultUsers[0], defaultUsers[1]],
            description: "Discutimos sobre accesibilidad, movilidad urbana y compartimos lugares accesibles en la ciudad.",
            comments: [
                Comment(
                    user: defaultUsers[2],
                    text: "Hola a todos! Conocen algún parque con buena accesibilidad?",
                    timestamp: Date().addingTimeInterval(-86400 * 1)
                ),
                Comment(
                    user: defaultUsers[6],
                    text: "El parque central tiene rampas recién instaladas. Muy recomendable!",
                    timestamp: Date().addingTimeInterval(-43200)
                )
            ],
            language: .spanish,
            nationality: .mexican,
            groupIconName: "group_mobility",
            coordenadas: (14.8715, -92.2540)
        )
        
        let grupo4 = GroupModel(
            name: "French Language Practice",
            creator: defaultUsers[4],
            creationDate: Date().addingTimeInterval(-86400 * 4),
            members: [defaultUsers[4], defaultUsers[10], defaultUsers[14]],
            description: "Pratiquons le français ensemble! Group for practicing French language skills.",
            comments: [
                Comment(
                    user: defaultUsers[4],
                    text: "Bienvenue à tous! Commençons par nous présenter en français.",
                    timestamp: Date().addingTimeInterval(-86400 * 4)
                )
            ],
            language: .french,
            nationality: .french,
            groupIconName: "group_french",
            coordenadas: (14.8850, -92.2520)
        )
        
        let grupo5 = GroupModel(
            name: "Italian Cooking Lovers",
            creator: defaultUsers[6],
            creationDate: Date().addingTimeInterval(-86400 * 2),
            members: [defaultUsers[6], defaultUsers[9], defaultUsers[1], defaultUsers[7]],
            description: "Amanti della cucina italiana! Share recipes and cooking tips.",
            comments: [
                Comment(
                    user: defaultUsers[6],
                    text: "Ciao a tutti! Qual è la vostra ricetta italiana preferita?",
                    timestamp: Date().addingTimeInterval(-86400 * 2)
                )
            ],
            language: .italian,
            nationality: .italian,
            groupIconName: "group_italian",
            coordenadas: (14.8680, -92.2610)
        )
        
        let grupo6 = GroupModel(
            name: "Portuguese Speakers Club",
            creator: defaultUsers[5],
            creationDate: Date().addingTimeInterval(-86400 * 5),
            members: [defaultUsers[5], defaultUsers[13], defaultUsers[8]],
            description: "Clube de conversação em português. Practice Portuguese with native speakers.",
            comments: [
                Comment(
                    user: defaultUsers[5],
                    text: "Olá! Vamos praticar português juntos?",
                    timestamp: Date().addingTimeInterval(-86400 * 5)
                )
            ],
            language: .portuguese,
            nationality: .portuguese,
            groupIconName: "group_portuguese",
            coordenadas: (14.8795, -92.2675)
        )

        let grupo7 = GroupModel(
            name: "Tech Accessibility",
            creator: defaultUsers[8],
            creationDate: Date().addingTimeInterval(-86400 * 6),
            members: [defaultUsers[8], defaultUsers[0], defaultUsers[12], defaultUsers[14], defaultUsers[3]],
            description: "Discussing accessible technology solutions for people with disabilities.",
            comments: [
                Comment(
                    user: defaultUsers[8],
                    text: "Let's share the most useful accessibility apps we've found!",
                    timestamp: Date().addingTimeInterval(-86400 * 6)
                )
            ],
            language: .english,
            nationality: .american,
            groupIconName: "group_tech",
            coordenadas: (14.8740, -92.2495)
        )
        
        let grupo8 = GroupModel(
            name: "Deporte Adaptado",
            creator: defaultUsers[2],
            creationDate: Date().addingTimeInterval(-86400 * 3),
            members: [defaultUsers[2], defaultUsers[7], defaultUsers[11], defaultUsers[6]],
            description: "Grupo para amantes del deporte adaptado. Compartimos eventos y experiencias.",
            comments: [
                Comment(
                    user: defaultUsers[2],
                    text: "¿Alguien conoce algún equipo de basquetbol adaptado en la ciudad?",
                    timestamp: Date().addingTimeInterval(-86400 * 3)
                )
            ],
            language: .spanish,
            nationality: .mexican,
            groupIconName: "group_sports",
            coordenadas: (14.8835, -92.2570)
        )
        
        let grupo9 = GroupModel(
            name: "Art and Disability",
            creator: defaultUsers[14],
            creationDate: Date().addingTimeInterval(-86400 * 2),
            members: [defaultUsers[14], defaultUsers[0], defaultUsers[4], defaultUsers[9]],
            description: "Exploring art and creativity in the context of disability.",
            comments: [
                Comment(
                    user: defaultUsers[14],
                    text: "L'art peut être une thérapie merveilleuse. Partageons nos expériences!",
                    timestamp: Date().addingTimeInterval(-86400 * 2)
                )
            ],
            language: .french,
            nationality: .french,
            groupIconName: "group_art",
            coordenadas: (14.8700, -92.2565)
        )
        
        let grupo10 = GroupModel(
            name: "Travel with Disabilities",
            creator: defaultUsers[12],
            creationDate: Date().addingTimeInterval(-86400 * 1),
            members: [defaultUsers[12], defaultUsers[2], defaultUsers[6], defaultUsers[10], defaultUsers[5]],
            description: "Sharing accessible travel tips and experiences around the world.",
            comments: [
                Comment(
                    user: defaultUsers[12],
                    text: "Just returned from an amazing accessible trip to Rome!",
                    timestamp: Date().addingTimeInterval(-86400 * 1)
                )
            ],
            language: .english,
            nationality: .american,
            groupIconName: "group_travel",
            coordenadas: (14.8775, -92.2510)
        )
        
        groups = [grupo1, grupo2, grupo3, grupo4, grupo5, grupo6, grupo7, grupo8, grupo9, grupo10]
    }
    
    var memberCount: Int {
        groups.reduce(0) { $0 + $1.members.count }
    }
    
    func createGroup(name: String, description: String, language: Language, nationality: Nationality, groupIconName: String, coordenadas: (lat: Double, lon: Double)) -> GroupModel? {
        guard let currentUser = userManager.currentUser else { return nil }
        
        let newGroup = GroupModel(
            name: name,
            creator: currentUser,
            creationDate: Date(),
            members: [currentUser],
            description: description,
            comments: [],
            language: language,
            nationality: nationality,
            groupIconName: groupIconName,
            coordenadas: coordenadas
        )
        
        groups.append(newGroup)
        return newGroup
    }
    
    func joinGroup(_ group: GroupModel, user: User) {
        if let index = groups.firstIndex(where: { $0.id == group.id }) {
            if !groups[index].members.contains(where: { $0.id == user.id }) {
                groups[index].members.append(user)
            }
        }
    }
    
    func addComment(to group: GroupModel, text: String, user: User) {
        if let index = groups.firstIndex(where: { $0.id == group.id }) {
            let newComment = Comment(user: user, text: text, timestamp: Date())
            groups[index].comments.append(newComment)
        }
    }
    
    func getGroupsForUser(_ user: User) -> [GroupModel] {
        return groups.filter { group in
            group.members.contains { $0.id == user.id }
        }
    }
    
    func getGroupsByLanguage(_ language: Language) -> [GroupModel] {
        return groups.filter { $0.language == language }
    }
    
    func getGroupsByNationality(_ nationality: Nationality) -> [GroupModel] {
        return groups.filter { $0.nationality == nationality }
    }
    
    func getNearbyGroups(referenceCoordenadas: (lat: Double, lon: Double), maxDistance: Double) -> [GroupModel] {
        return groups.filter { group in
            let distance = userManager.calcularDistancia(
                from: referenceCoordenadas,
                to: group.coordenadas
            )
            return distance <= maxDistance
        }
    }
    
    func getGroupsSortedByDistance(from coordenadas: (lat: Double, lon: Double)) -> [GroupModel] {
        return groups.sorted { group1, group2 in
            let distance1 = userManager.calcularDistancia(from: coordenadas, to: group1.coordenadas)
            let distance2 = userManager.calcularDistancia(from: coordenadas, to: group2.coordenadas)
            return distance1 < distance2
        }
    }
}
