//
//  AudioRecorderViewModel.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 15/10/25.
//


import Foundation
internal import Combine

class AudioRecorderViewModel: ObservableObject {
    @Published var showPermissionAlert = false
    @Published var recordings: [AudioRecording] = []
    @Published var isRecording = false
    @Published var recordingTime: TimeInterval = 0
    
    private let recorderManager = AudioRecorderManager()
    let playerManager = AudioPlayerManager()
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Observar cambios del recorder
        recorderManager.$recordings
            .assign(to: &$recordings)
        
        recorderManager.$isRecording
            .assign(to: &$isRecording)
        
        recorderManager.$recordingTime
            .assign(to: &$recordingTime)
    }
    
    // MARK: - Recording Methods
    func startRecording() {
        recorderManager.requestPermission { [weak self] granted in
            if granted {
                _ = self?.recorderManager.startRecording()
            } else {
                self?.showPermissionAlert = true
            }
        }
    }
    
    func stopRecording() {
        _ = recorderManager.stopRecording()
    }
    
    func cancelRecording() {
        recorderManager.cancelRecording()
    }
    
    func deleteRecording(_ recording: AudioRecording) {
        // Si se está reproduciendo, detenerlo primero
        if playerManager.currentlyPlayingID == recording.id {
            playerManager.stopAudio()
        }
        recorderManager.deleteRecording(recording)
    }
    
    // MARK: - Playback Methods
    func togglePlayback(for recording: AudioRecording) {
        playerManager.playAudio(recording: recording)
    }
    
    // MARK: - Format Methods
    func formattedRecordingTime() -> String {
        recorderManager.formatTime(recordingTime)
    }
}
