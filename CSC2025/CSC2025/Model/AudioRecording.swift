//
//  AudioRecording.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 15/10/25.
//

import Foundation

struct AudioRecording: Identifiable, Codable {
    let id: UUID
    let url: URL
    let fileName: String
    let createdAt: Date
    let duration: TimeInterval
    
    init(url: URL, duration: TimeInterval = 0) {
        self.id = UUID()
        self.url = url
        self.fileName = url.lastPathComponent
        self.createdAt = Date()
        self.duration = duration
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: createdAt)
    }
    
    var formattedDuration: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
