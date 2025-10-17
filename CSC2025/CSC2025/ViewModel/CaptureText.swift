//
//  AbrirCamaraIntent.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 14/10/25.
//

import SwiftUI
import VisionKit
internal import Combine
import AVFoundation
import AppIntents

// MARK: - App Intents para Siri
struct AbrirCamaraIntent: AppIntent {
    static var title: LocalizedStringResource = "Abrir Camara"
    static var description: IntentDescription = "Abre la cámara para escanear texto"
    
    func perform() async throws -> some IntentResult {
        NotificationCenter.default.post(name: Notification.Name("AbrirCamara"), object: nil)
        return .result()
    }
}

struct MiAppShortcut: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: AbrirCamaraIntent(),
            phrases: [
                "Abre el escaner en \(.applicationName)",
                "Escanea el texto usando \(.applicationName)"
            ],
            shortTitle: "Abrir Camara",
            systemImageName: "camera.fill"
        )
    }
}

// MARK: - ScanView
struct ScanView: UIViewControllerRepresentable {
    @ObservedObject var scanProvider: ScanProvider
    
    func makeUIViewController(context: Context) -> DataScannerViewController {
        let dataScannerViewController = DataScannerViewController(
            recognizedDataTypes: [.text()],
            qualityLevel: .fast,
            isHighlightingEnabled: true
        )
        dataScannerViewController.delegate = scanProvider
        try? dataScannerViewController.startScanning()
        return dataScannerViewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
}

// MARK: - ScanProvider (ViewModel)
@MainActor
final class ScanProvider: NSObject, DataScannerViewControllerDelegate, AVSpeechSynthesizerDelegate, ObservableObject {
    @Published var text: String = ""
    @Published var translatedText: String = "not translated yet"
    @Published var error: DataScannerViewController.ScanningUnavailable?
    @Published var showSheet = false
    @Published var isTranslating: Bool = false
    
    let synthesizer = AVSpeechSynthesizer()
    private var textQueue: [String] = []
    
    override init() {
        super.init()
        synthesizer.delegate = self
    }
    
    func dataScanner(
        _ dataScanner: DataScannerViewController,
        didAdd addedItems: [RecognizedItem],
        allItems: [RecognizedItem]
    ) {
        guard let item = addedItems.first else { return }
        
        switch item {
        case .text(let recognizedText):
            let newText = recognizedText.transcript
            self.text = newText
            self.showSheet = true
            self.isTranslating = true
            self.translatedText = "not translated yet"
            
            textQueue.append(newText)
            
            // 🔹 Simulación de traducción con retardo
            Task {
                try? await Task.sleep(for: .seconds(2)) // Simula tiempo de procesamiento
                
                let lowerText = newText.lowercased()
                var simulatedTranslation = ""
                
                if lowerText.contains("alto") {
                    simulatedTranslation = "Stop"
                } else if lowerText.contains("peligro") {
                    simulatedTranslation = "Danger, High Voltage"
                } else if lowerText.contains("discap") {
                    simulatedTranslation = "Handicap Only"
                } else {
                    simulatedTranslation = "Unrecognized sign"
                }
                
                self.translatedText = simulatedTranslation
                self.isTranslating = false
            }
            
            if !synthesizer.isSpeaking {
                speakNext()
            }
            
            print("Texto detectado: \(recognizedText)")
            
        case .barcode(_):
            break
            
        @unknown default:
            break
        }
    }
    
    func dataScanner(
        _ dataScanner: DataScannerViewController,
        becameUnavailableWithError error: DataScannerViewController.ScanningUnavailable
    ) {
        print(error)
    }
    
    func speakNext() {
        guard !textQueue.isEmpty else {
            synthesizer.pauseSpeaking(at: .word)
            return
        }
        let textToSpeak = textQueue.removeFirst()
        
        let utterance = AVSpeechUtterance(string: textToSpeak)
        utterance.voice = AVSpeechSynthesisVoice(language: "es-ES")
        
        synthesizer.speak(utterance)
    }
    
    func speechSynthesizer(
        _ synthesizer: AVSpeechSynthesizer,
        didFinish utterance: AVSpeechUtterance
    ) {
        speakNext()
    }
}
