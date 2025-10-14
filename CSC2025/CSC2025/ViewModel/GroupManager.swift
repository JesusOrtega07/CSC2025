//
//  GroupManager.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.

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
            groupIconName: "group_visual"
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
            groupIconName: "group_cultural"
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
            groupIconName: "group_mobility"
        )
        
        groups = [grupo1, grupo2, grupo3]
    }
    
    var memberCount: Int {
        groups.reduce(0) { $0 + $1.members.count }
    }
    
    func createGroup(name: String, description: String, language: Language, nationality: Nationality, groupIconName: String) -> GroupModel? {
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
            groupIconName: groupIconName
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
}
