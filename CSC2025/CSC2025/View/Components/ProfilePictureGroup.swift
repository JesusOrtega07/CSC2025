//  GroupProfilePicture.swift
//  CSC2025
//

import SwiftUI

struct GroupProfilePicture: View {
    let members: [User]
    let size: CGFloat
    let maxVisibleMembers: Int
    
    init(members: [User], size: CGFloat = 100, maxVisibleMembers: Int = 4) {
        self.members = members
        self.size = size
        self.maxVisibleMembers = maxVisibleMembers
    }
    
    private var visibleMembers: [User] {
        Array(members.prefix(maxVisibleMembers))
    }
    
    private var remainingCount: Int {
        max(members.count - maxVisibleMembers, 0)
    }
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: size, height: size)
            
            if members.isEmpty {
                Image(systemName: "person.3.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: size * 0.6, height: size * 0.6)
                    .foregroundColor(.gray)
            } else if members.count == 1 {
                singleMemberView(members[0])
            } else {
                multiMemberGrid
            }
        }
    }
    
    private func singleMemberView(_ member: User) -> some View {
        Image(member.profileIconName)
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(Circle())
    }
    
    private var multiMemberGrid: some View {
        GeometryReader { geometry in
            let itemSize = geometry.size.width / 2
            let smallItemSize = itemSize * 0.9
            
            ZStack {
                switch visibleMembers.count {
                case 2:
                    HStack(spacing: 2) {
                        memberImage(visibleMembers[0], size: smallItemSize)
                        memberImage(visibleMembers[1], size: smallItemSize)
                    }
                    
                case 3:
                    VStack(spacing: 2) {
                        memberImage(visibleMembers[0], size: smallItemSize)
                        HStack(spacing: 2) {
                            memberImage(visibleMembers[1], size: smallItemSize * 0.9)
                            memberImage(visibleMembers[2], size: smallItemSize * 0.9)
                        }
                    }
                    
                default:
                    VStack(spacing: 2) {
                        HStack(spacing: 2) {
                            memberImage(visibleMembers[0], size: smallItemSize * 0.9)
                            memberImage(visibleMembers[1], size: smallItemSize * 0.9)
                        }
                        HStack(spacing: 2) {
                            if visibleMembers.count > 2 {
                                memberImage(visibleMembers[2], size: smallItemSize * 0.9)
                            }
                            if remainingCount > 0 {
                                remainingMembersView(size: smallItemSize * 0.9)
                            } else if visibleMembers.count > 3 {
                                memberImage(visibleMembers[3], size: smallItemSize * 0.9)
                            }
                        }
                    }
                }
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
        .frame(width: size, height: size)
    }
    
    private func memberImage(_ member: User, size: CGFloat) -> some View {
        Image(member.profileIconName)
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(Circle())
    }
    
    private func remainingMembersView(size: CGFloat) -> some View {
        ZStack {
            Circle()
                .fill(Color.blue)
                .frame(width: size, height: size)
            
            Text("+\(remainingCount)")
                .font(.system(size: size * 0.3, weight: .bold))
                .foregroundColor(.white)
        }
    }
}
