//
//  AudioRecorderManager.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 15/10/25.
//

import AVFoundation
internal import Combine

class AudioRecorderManager: NSObject, ObservableObject {
    // MARK: - Published Properties
    @Published var isRecording = false
    @Published var recordingTime: TimeInterval = 0
    @Published var recordings: [AudioRecording] = []
    
    // MARK: - Private Properties
    private var audioRecorder: AVAudioRecorder?
    private var audioSession: AVAudioSession!
    private var timer: Timer?
    private var currentRecordingURL: URL?
    
    // MARK: - Initialization
    override init() {
        super.init()
        setupAudioSession()
        loadExistingRecordings()
    }
    
    // MARK: - Audio Session Setup
    private func setupAudioSession() {
        audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.playAndRecord, mode: .default)
            try audioSession.setActive(true)
        } catch {
            print("Error configurando sesión de audio: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Permission Request
    func requestPermission(completion: @escaping (Bool) -> Void) {
        audioSession.requestRecordPermission { granted in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }
    
    // MARK: - Start Recording
    func startRecording() -> Bool {
        guard !isRecording else { return false }
        
        // Generar URL única para el archivo
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let timestamp = Date().timeIntervalSince1970
        let fileName = "myRcd\(Int(timestamp)).m4a"
        currentRecordingURL = documentsPath.appendingPathComponent(fileName)
        
        guard let url = currentRecordingURL else { return false }
        
        // Configuración de grabación
        let settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 44100,
            AVNumberOfChannelsKey: 2,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]
        
        do {
            audioRecorder = try AVAudioRecorder(url: url, settings: settings)
            audioRecorder?.delegate = self
            audioRecorder?.record()
            
            isRecording = true
            startTimer()
            
            return true
        } catch {
            print("Error iniciando grabación: \(error.localizedDescription)")
            return false
        }
    }
    
    // MARK: - Stop Recording
    func stopRecording() -> AudioRecording? {
        guard isRecording, let url = currentRecordingURL else { return nil }
        
        audioRecorder?.stop()
        isRecording = false
        stopTimer()
        
        let recording = AudioRecording(url: url, duration: recordingTime)
        recordings.insert(recording, at: 0) // Insertar al principio (más reciente)
        
        currentRecordingURL = nil
        return recording
    }
    
    // MARK: - Cancel Recording
    func cancelRecording() {
        guard isRecording else { return }
        
        audioRecorder?.stop()
        isRecording = false
        stopTimer()
        
        // Eliminar archivo temporal
        if let url = currentRecordingURL {
            try? FileManager.default.removeItem(at: url)
        }
        
        currentRecordingURL = nil
    }
    
    // MARK: - Delete Recording
    func deleteRecording(_ recording: AudioRecording) {
        // Eliminar archivo físico
        try? FileManager.default.removeItem(at: recording.url)
        
        // Eliminar de la lista
        recordings.removeAll { $0.id == recording.id }
    }
    
    // MARK: - Load Existing Recordings
    private func loadExistingRecordings() {
        do {
            let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let urls = try FileManager.default.contentsOfDirectory(
                at: documentsPath,
                includingPropertiesForKeys: [.creationDateKey],
                options: .skipsHiddenFiles
            )
            
            // Filtrar solo archivos .m4a
            let audioURLs = urls.filter { $0.pathExtension == "m4a" }
            
            // Crear recordings y ordenar por fecha (más recientes primero)
            recordings = audioURLs.compactMap { url in
                guard let attributes = try? FileManager.default.attributesOfItem(atPath: url.path),
                      let creationDate = attributes[.creationDate] as? Date else {
                    return AudioRecording(url: url)
                }
                
                // Obtener duración del audio
                let asset = AVURLAsset(url: url)
                let duration = asset.duration.seconds
                
                var recording = AudioRecording(url: url, duration: duration)
                return recording
            }.sorted { $0.createdAt > $1.createdAt }
            
        } catch {
            print("Error cargando grabaciones: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Timer
    private func startTimer() {
        recordingTime = 0
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.recordingTime += 0.1
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
        recordingTime = 0
    }
    
    // MARK: - Format Time
    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - AVAudioRecorderDelegate
extension AudioRecorderManager: AVAudioRecorderDelegate {
    func audioRecorderDidFinishRecording(_ recorder: AVAudioRecorder, successfully flag: Bool) {
        if !flag {
            print("Grabación finalizada sin éxito")
        }
    }
    
    func audioRecorderEncodeErrorDidOccur(_ recorder: AVAudioRecorder, error: Error?) {
        print("Error de codificación: \(error?.localizedDescription ?? "desconocido")")
    }
}
