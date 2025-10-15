//
//  AudioPlayerManager.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 15/10/25.
//

import AVFoundation
internal import Combine

class AudioPlayerManager: NSObject, ObservableObject {
    @Published var isPlaying = false
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var currentlyPlayingID: UUID?
    
    private var audioPlayer: AVAudioPlayer?
    private var timer: Timer?
    
    // MARK: - Play Audio
    func playAudio(recording: AudioRecording) {
        // Si ya está reproduciendo este audio, pausar
        if currentlyPlayingID == recording.id && isPlaying {
            pauseAudio()
            return
        }
        
        // Si es un audio diferente, detener el anterior
        if currentlyPlayingID != recording.id {
            stopAudio()
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: recording.url)
            audioPlayer?.delegate = self
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            
            duration = audioPlayer?.duration ?? 0
            currentlyPlayingID = recording.id
            isPlaying = true
            
            startTimer()
        } catch {
            print("Error reproduciendo audio: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Pause Audio
    func pauseAudio() {
        audioPlayer?.pause()
        isPlaying = false
        stopTimer()
    }
    
    // MARK: - Stop Audio
    func stopAudio() {
        audioPlayer?.stop()
        audioPlayer = nil
        isPlaying = false
        currentTime = 0
        currentlyPlayingID = nil
        stopTimer()
    }
    
    // MARK: - Timer
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let player = self.audioPlayer else { return }
            self.currentTime = player.currentTime
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    // MARK: - Format Time
    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - AVAudioPlayerDelegate
extension AudioPlayerManager: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        stopAudio()
    }
}
