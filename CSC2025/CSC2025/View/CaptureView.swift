import SwiftUI

struct CaptureView: View {
    @Environment(\.dismiss) private var dismiss   // 👈 para cerrar la vista
    @StateObject var scanProvider = ScanProvider()
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            
            ScanView(scanProvider: scanProvider)
            
            // 🔘 Botón de cerrar (arriba a la izquierda)
            Button(action: {
                dismiss()
            }) {
                Image(systemName: "xmark.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.gray)
                    .padding()
            }
        }
        .sheet(isPresented: $scanProvider.showSheet) {
            VStack(alignment: .leading, spacing: 20) {
                
                // 🟢 Texto original
                VStack(alignment: .leading, spacing: 8) {
                    Text("Texto detectado:")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    
                    Text(scanProvider.text)
                        .font(.system(.body, design: .rounded))
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }
                
                // 🔵 Traducción simulada
                VStack(alignment: .leading, spacing: 8) {
                    Text("Traducción:")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    
                    if scanProvider.isTranslating {
                        ProgressView("Traduciendo...")
                            .padding(.top, 8)
                    } else {
                        Text(scanProvider.translatedText)
                            .font(.system(.body, design: .rounded))
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .presentationDragIndicator(.visible)
            .presentationDetents([.medium, .large])
        }
    }
}
