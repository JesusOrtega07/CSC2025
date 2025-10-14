//
//  CameraPreviewUIView.swift
//  CSC2025
//
//  Created by Arael Hidalgo Juárez on 14/10/25.
//
import SwiftUI
import AVFoundation
import UIKit

// MARK: - Vista de Preview de Cámara
class CameraPreviewUIView: UIView {
    private var captureSession: AVCaptureSession?
    
    override class var layerClass: AnyClass {
        AVCaptureVideoPreviewLayer.self
    }
    
    var videoPreviewLayer: AVCaptureVideoPreviewLayer {
        return layer as! AVCaptureVideoPreviewLayer
    }
    
    func updateSession(_ session: AVCaptureSession) {
        self.captureSession = session
        videoPreviewLayer.session = session
        videoPreviewLayer.videoGravity = .resizeAspectFill
    }
}

// MARK: - UIViewController para manejar la cámara
class CameraViewController: UIViewController {
    private let captureSession = AVCaptureSession()
    private let sessionQueue = DispatchQueue(label: "camera.session.queue")
    private var previewView: CameraPreviewUIView!
    private var currentCameraPosition: AVCaptureDevice.Position = .front
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Configurar la vista de preview
        previewView = CameraPreviewUIView()
        previewView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(previewView)
        
        NSLayoutConstraint.activate([
            previewView.topAnchor.constraint(equalTo: view.topAnchor),
            previewView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            previewView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            previewView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        checkCameraPermissions()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        startSession()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopSession()
    }
    
    private func checkCameraPermissions() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            setupCamera()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                if granted {
                    DispatchQueue.main.async {
                        self?.setupCamera()
                    }
                }
            }
        case .denied, .restricted:
            print("Acceso a cámara denegado")
        @unknown default:
            break
        }
    }
    
    private func setupCamera() {
        sessionQueue.async { [weak self] in
            self?.configureSession()
        }
    }
    
    private func configureSession() {
        captureSession.beginConfiguration()
        captureSession.sessionPreset = .high
        
        // Agregar input de video
        guard let videoDevice = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                       for: .video,
                                                       position: currentCameraPosition) else {
            captureSession.commitConfiguration()
            return
        }
        
        do {
            let videoDeviceInput = try AVCaptureDeviceInput(device: videoDevice)
            
            if captureSession.canAddInput(videoDeviceInput) {
                captureSession.addInput(videoDeviceInput)
            }
        } catch {
            print("Error configurando cámara: \(error)")
            captureSession.commitConfiguration()
            return
        }
        
        captureSession.commitConfiguration()
        
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.previewView.updateSession(self.captureSession)
        }
    }
    
    func startSession() {
        sessionQueue.async { [weak self] in
            if !(self?.captureSession.isRunning ?? false) {
                self?.captureSession.startRunning()
            }
        }
    }
    
    func stopSession() {
        sessionQueue.async { [weak self] in
            if self?.captureSession.isRunning ?? false {
                self?.captureSession.stopRunning()
            }
        }
    }
    
    func switchCamera() {
        sessionQueue.async { [weak self] in
            guard let self = self else { return }
            
            self.captureSession.beginConfiguration()
            
            // Remover input actual
            if let currentInput = self.captureSession.inputs.first as? AVCaptureDeviceInput {
                self.captureSession.removeInput(currentInput)
            }
            
            // Cambiar posición de cámara
            self.currentCameraPosition = self.currentCameraPosition == .front ? .back : .front
            
            // Agregar nuevo input
            guard let newDevice = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                         for: .video,
                                                         position: self.currentCameraPosition) else {
                self.captureSession.commitConfiguration()
                return
            }
            
            do {
                let newInput = try AVCaptureDeviceInput(device: newDevice)
                if self.captureSession.canAddInput(newInput) {
                    self.captureSession.addInput(newInput)
                }
            } catch {
                print("Error cambiando cámara: \(error)")
            }
            
            self.captureSession.commitConfiguration()
        }
    }
}

// MARK: - Vista SwiftUI Reutilizable
struct LiveCameraView: UIViewControllerRepresentable {
    @Binding var isCameraActive: Bool
    var onSwitchCamera: (() -> Void)?
    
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
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject {
        var parent: LiveCameraView
        var cameraController: CameraViewController?
        
        init(_ parent: LiveCameraView) {
            self.parent = parent
        }
        
        func switchCamera() {
            cameraController?.switchCamera()
        }
    }
}
