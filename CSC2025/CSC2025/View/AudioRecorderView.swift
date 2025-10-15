//
//  AudioRecorderView.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 15/10/25.
//

//EJEMPLO DE AUDIO-RECORDER
//Los audios se guardan en el document directory de la aplicacíon y se acceden a traves del nombre del archivo. Para uso escalable o
//conversión a texto, accede a traves del ID jsus

import SwiftUI

struct AudioRecorderView: View {
    @StateObject private var viewModel = AudioRecorderViewModel()
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Lista de grabaciones
                if viewModel.recordings.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "waveform")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("No hay grabaciones")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        Text("Toca el botón rojo para grabar")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("No hay grabaciones. Toca el botón rojo para comenzar a grabar")
                } else {
                    List {
                        ForEach(viewModel.recordings) { recording in
                            AudioRecordingRow(
                                recording: recording,
                                isPlaying: viewModel.playerManager.currentlyPlayingID == recording.id && viewModel.playerManager.isPlaying,
                                currentTime: viewModel.playerManager.currentlyPlayingID == recording.id ? viewModel.playerManager.currentTime : 0,
                                onPlayTap: {
                                    viewModel.togglePlayback(for: recording)
                                },
                                onDeleteTap: {
                                    viewModel.deleteRecording(recording)
                                }
                            )
                        }
                    }
                    .accessibilityLabel("Lista de grabaciones de audio")
                    .accessibilityHint("Desliza para ver todas tus grabaciones")
                }
                
                // Controles de grabación
                VStack(spacing: 15) {
                    Divider()
                    
                    if viewModel.isRecording {
                        Text(viewModel.formattedRecordingTime())
                            .font(.system(size: 36, weight: .bold, design: .monospaced))
                            .foregroundColor(.red)
                            .accessibilityLabel("Tiempo de grabación: \(viewModel.formattedRecordingTime())")
                    }
                    
                    HStack(spacing: 50) {
                        // Botón cancelar (solo al grabar)
                        if viewModel.isRecording {
                            Button(action: {
                                viewModel.cancelRecording()
                            }) {
                                ZStack {
                                    Circle()
                                        .fill(Color.gray)
                                        .frame(width: 60, height: 60)
                                    
                                    Image(systemName: "xmark")
                                        .font(.system(size: 24, weight: .semibold))
                                        .foregroundColor(.white)
                                }
                            }
                            .accessibilityLabel("Cancelar grabación")
                            .accessibilityHint("Descarta la grabación actual sin guardarla")
                        }
                        
                        // Botón principal grabar/detener
                        Button(action: {
                            if viewModel.isRecording {
                                viewModel.stopRecording()
                            } else {
                                viewModel.startRecording()
                            }
                        }) {
                            ZStack {
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 70, height: 70)
                                
                                if viewModel.isRecording {
                                    // Animación de pulso al grabar
                                    Circle()
                                        .stroke(Color.white, lineWidth: 6)
                                        .frame(width: 85, height: 85)
                                    
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.white)
                                        .frame(width: 28, height: 28)
                                } else {
                                    Circle()
                                        .fill(Color.white)
                                        .frame(width: 28, height: 28)
                                }
                            }
                        }
                        .accessibilityLabel(viewModel.isRecording ? "Detener y guardar" : "Grabar audio")
                        .accessibilityHint(viewModel.isRecording ? "Detiene y guarda la grabación actual" : "Comienza a grabar un nuevo audio")
                        .accessibilityFocused($isScreenFocused)
                    }
                    .padding(.vertical, 20)
                }
                .background(Color(.systemBackground))
            }
            .navigationTitle("Grabar Audio")
            .navigationBarTitleDisplayMode(.inline)
        }
        .alert("Permiso Requerido", isPresented: $viewModel.showPermissionAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Necesitas dar permiso para usar el micrófono en Configuración")
        }
        .onAppear {
            guard !hasAnnounced else { return }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isScreenFocused = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    UIAccessibility.post(
                        notification: .announcement,
                        argument: "Pantalla de grabación de audio. Toca el botón rojo para iniciar o detener la grabación"
                    )
                    hasAnnounced = true
                }
            }
        }
    }
}

// MARK: - Audio Recording Row
struct AudioRecordingRow: View {
    let recording: AudioRecording
    let isPlaying: Bool
    let currentTime: TimeInterval
    let onPlayTap: () -> Void
    let onDeleteTap: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Botón de play/pause
            Button(action: onPlayTap) {
                ZStack {
                    Circle()
                        .fill(isPlaying ? Color.red : Color.blue)
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
            }
            .buttonStyle(PlainButtonStyle())
            .accessibilityLabel(isPlaying ? "Pausar" : "Reproducir")
            .accessibilityHint(isPlaying ? "Pausa la reproducción del audio" : "Reproduce este audio")
            
            VStack(alignment: .leading, spacing: 4) {
                Text(recording.fileName)
                    .font(.headline)
                    .lineLimit(1)
                
                Text(recording.formattedDate)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                if isPlaying {
                    Text(formatTime(currentTime) + " / " + recording.formattedDuration)
                        .font(.caption2)
                        .foregroundColor(.blue)
                } else {
                    Text(recording.formattedDuration)
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            // Botón de eliminar
            Button(action: onDeleteTap) {
                Image(systemName: "trash")
                    .font(.system(size: 18))
                    .foregroundColor(.red)
            }
            .buttonStyle(PlainButtonStyle())
            .accessibilityLabel("Eliminar grabación")
            .accessibilityHint("Elimina permanentemente esta grabación")
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .contain)
    }
    
    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

#Preview {
    AudioRecorderView()
}
