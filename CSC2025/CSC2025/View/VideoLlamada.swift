//
//  VideoLlamada.swift
//  CSC2025
//
//  Created by Dan Figueroa on 14/10/25.
//

import SwiftUI

struct VideoLlamada: View {
    let groupName: String
    @Environment(\.dismiss) var dismiss
    @State private var isCameraActive = false
    
    init(groupName: String = "Grupo") {
        self.groupName = groupName
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano
                    .ignoresSafeArea()
                
                Rectangle()
                    .overlay(
                        VStack(spacing: 0) {
                            // Header con nombre del grupo y botón
                            HStack(spacing: geo.size.height * 0.17) {
                                Text(groupName)
                                    .foregroundColor(.white)
                                    .font(.custom(FontUtility.bold.name, size: 20))
                                    .padding(.top, 30)
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "balon", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                            }
                            .padding(.bottom, 20)
                            
                            // Vista de Cámara Integrada
                            LiveCameraView(isCameraActive: $isCameraActive)
                                .frame(height: geo.size.height * 0.28)
                                .cornerRadius(20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.2), lineWidth: 2)
                                )
                                .padding(.horizontal, 20)
                                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                            
                            Spacer()
                                .frame(height: geo.size.height * 0.04)
                            
                            // Botones de control
                            HStack(spacing: geo.size.height * 0.04) {
                                CustomButton(action: {
                                    // Toggle cámara
                                    isCameraActive.toggle()
                                }, style: .smallImage(imageName: "videollamada", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                                

                                
                                CustomButton(action: {
                                    // Micrófono
                                }, style: .smallImage(imageName: "microfono1", width: geo.size.width * 0.09, height: geo.size.height * 0.05))
                              
                                .cornerRadius(20)
                                
                                CustomButton(action: {
                                    // Traducir
                                }, style: .smallImage(imageName: "traducir", width: geo.size.width * 0.095, height: geo.size.height * 0.05))
                                
                                .cornerRadius(20)
                                
                                CustomButton(action: {
                                    // Cambiar cámara (frontal/trasera)
                                    // Aquí necesitarías implementar el switch
                                }, style: .smallImage(imageName: "balon", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                            .glassEffect(in: .rect(cornerRadius: 50.0))
                            .glassEffect(.regular.tint(.moradoMexicano).interactive())
                        }
                    )
                    .foregroundColor(.white.opacity(0.1))
                    .frame(width: geo.size.width * 0.92, height: geo.size.height * 0.55)
                    .cornerRadius(geo.size.width * 0.07)
                    .position(x: geo.size.width / 2, y: geo.size.height * 0.28)
                
                // TextEditor para mensajes
                Rectangle()
                    .overlay(
                        CustomTextField(
                            placeholder: "Escribe tu mensaje aquí...",
                            text: .constant(""),
                            type: .textEditor,
                            backgroundColor: .moradoMexicano.opacity(0.2),
                            foregroundColor: .black,
                            tittleColor: .black,
                            cornerRadius: 12,
                            height: geo.size.height * 0.32,
                            width: geo.size.width * 0.9,
                            minHeight: geo.size.height * 0.32,
                            maxHeight: geo.size.height * 0.30
                        )
                        .padding(.bottom, geo.size.height * 0.18)
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.60)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.84)
            }
            
            // Botón de retroceso
            CustomButton(action: {
                isCameraActive = false // Detener cámara antes de salir
                dismiss()
            }, style: .image(imageName: "Bbalon", width: geo.size.width * 0.15, height: geo.size.height * 0.15))
            .position(x: geo.size.width * 0.12, y: geo.size.height * 0.01)
        }
        .onAppear {
            // Activar la cámara al entrar a la vista
            isCameraActive = true
        }
        .onDisappear {
            // Desactivar la cámara al salir de la vista
            isCameraActive = false
        }
    }
}

#Preview {
    VideoLlamada(groupName: "Huaceleros Tap")
}

// MARK: - Versión Mejorada con Control de Cámara
// Si quieres poder cambiar entre cámara frontal/trasera, necesitas modificar LiveCameraView
// Aquí está la versión mejorada:

struct VideoLlamadaConCameraSwitcher: View {
    let groupName: String
    @Environment(\.dismiss) var dismiss
    @State private var isCameraActive = false
    @State private var switchCameraTrigger = false
    
    init(groupName: String = "Grupo") {
        self.groupName = groupName
    }
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano
                    .ignoresSafeArea()
                
                Rectangle()
                    .overlay(
                        VStack(spacing: 0) {
                            // Header
                            HStack(spacing: geo.size.height * 0.17) {
                                Text(groupName)
                                    .foregroundColor(.white)
                                    .font(.custom(FontUtility.bold.name, size: 20))
                                    .padding(.top, 30)
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "balon", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                            }
                            .padding(.bottom, 20)
                            
                            // Vista de Cámara con overlay de controles
                            ZStack(alignment: .topTrailing) {
                                LiveCameraViewEnhanced(
                                    isCameraActive: $isCameraActive,
                                    switchCameraTrigger: $switchCameraTrigger
                                )
                                .frame(height: geo.size.height * 0.28)
                                .cornerRadius(20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.2), lineWidth: 2)
                                )
                                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                                
                                // Botón flotante para cambiar cámara
                                Button(action: {
                                    switchCameraTrigger.toggle()
                                }) {
                                    Image(systemName: "camera.rotate")
                                        .foregroundColor(.white)
                                        .padding(10)
                                        .background(Circle().fill(Color.black.opacity(0.5)))
                                }
                                .padding(12)
                            }
                            .padding(.horizontal, 20)
                            
                            Spacer()
                                .frame(height: geo.size.height * 0.04)
                            
                            // Botones de control
                            HStack(spacing: geo.size.height * 0.04) {
                                CustomButton(action: {
                                    isCameraActive.toggle()
                                }, style: .smallImage(imageName: "videollamada", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                                
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "microfono1", width: geo.size.width * 0.09, height: geo.size.height * 0.05))
                                .background(Color.white)
                                .cornerRadius(20)
                                
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "traducir", width: geo.size.width * 0.095, height: geo.size.height * 0.05))
                                .background(Color.white)
                                .cornerRadius(20)
                                
                                CustomButton(action: {
                                    
                                }, style: .smallImage(imageName: "balon", width: geo.size.width * 0.09, height: geo.size.height * 0.09))
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                            .glassEffect(in: .rect(cornerRadius: 50.0))
                            .glassEffect(.regular.tint(.moradoMexicano).interactive())
                        }
                    )
                    .foregroundColor(.white.opacity(0.1))
                    .frame(width: geo.size.width * 0.92, height: geo.size.height * 0.55)
                    .cornerRadius(geo.size.width * 0.07)
                    .position(x: geo.size.width / 2, y: geo.size.height * 0.28)
                
                Rectangle()
                    .overlay(
                        CustomTextField(
                            placeholder: "Escribe tu mensaje aquí...",
                            text: .constant(""),
                            type: .textEditor,
                            backgroundColor: .moradoMexicano.opacity(0.2),
                            foregroundColor: .black,
                            tittleColor: .black,
                            cornerRadius: 12,
                            height: geo.size.height * 0.32,
                            width: geo.size.width * 0.9,
                            minHeight: geo.size.height * 0.32,
                            maxHeight: geo.size.height * 0.30
                        )
                        .padding(.bottom, geo.size.height * 0.18)
                    )
                    .foregroundColor(.white)
                    .frame(width: geo.size.width * 1, height: geo.size.height * 0.60)
                    .cornerRadius(geo.size.width * 0.09)
                    .position(x: geo.size.width * 0.5, y: geo.size.height * 0.84)
            }
            
            CustomButton(action: {
                isCameraActive = false
                dismiss()
            }, style: .image(imageName: "Bbalon", width: geo.size.width * 0.15, height: geo.size.height * 0.15))
            .position(x: geo.size.width * 0.12, y: geo.size.height * 0.01)
        }
        .onAppear {
            isCameraActive = true
        }
        .onDisappear {
            isCameraActive = false
        }
    }
}

// MARK: - LiveCameraView Mejorada con Switch
struct LiveCameraViewEnhanced: UIViewControllerRepresentable {
    @Binding var isCameraActive: Bool
    @Binding var switchCameraTrigger: Bool
    
    func makeUIViewController(context: Context) -> CameraViewController {
        let controller = CameraViewController()
        context.coordinator.cameraController = controller
        return controller
    }
    
    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {
        if isCameraActive {
            uiViewController.startSession()
        } else {
            uiViewController.stopSession()
        }
        
        // Detectar cambio en switchCameraTrigger para cambiar cámara
        if context.coordinator.lastSwitchState != switchCameraTrigger {
            context.coordinator.lastSwitchState = switchCameraTrigger
            uiViewController.switchCamera()
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject {
        var parent: LiveCameraViewEnhanced
        var cameraController: CameraViewController?
        var lastSwitchState: Bool = false
        
        init(_ parent: LiveCameraViewEnhanced) {
            self.parent = parent
            self.lastSwitchState = parent.switchCameraTrigger
        }
    }
}
