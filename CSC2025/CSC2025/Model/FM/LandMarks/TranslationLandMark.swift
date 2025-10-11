//
//  TranslationLandMark.swift
//  CSC2025
//
//  Created by Jesus Ortega on 10/10/25.
//

import Foundation
import FoundationModels
import Playgrounds


struct Landmark: Hashable, Codable, Identifiable {
    var id: UUID
    var translation: String
}

@Observable
@MainActor
final class SimpleTranslator {
    private var session: LanguageModelSession
    private(set) var result: String = ""
    
    init(sourceText: String, from sourceLanguage: String, to targetLanguage: String) {
        self.session = LanguageModelSession(
            tools: [],
            instructions: Instructions {
                """
                You are a professional translator. Translate the following text from \(sourceLanguage) to \(targetLanguage).
                
                Source text: "\(sourceText)"
                
                Rules:
                - Provide only the translated text
                - Maintain the original meaning and tone
                - Don't add any explanations
                - Be accurate and natural in the target language
                """
            }
        )
    }
    
    func translate() async throws {
        let stream = session.streamResponse(
            generating: String.self,
            includeSchemaInPrompt: false,
            options: GenerationOptions(sampling: .greedy)
        ) {
            "Provide the translation now."
        }

        for try await partialResponse in stream {
            result = partialResponse.content
        }
    }
    
    func prewarm() {
        session.prewarm()
    }
}

#Playground{
    let translator = SimpleTranslator(
        sourceText: "Imaginate viajar a otro país y no poder entender ni un poco de lo que está pasando",
        from: "Spanish",
        to: "English"
    )

    // Ejecutar la traducción
    try await translator.translate()

    // Obtener resultado
    print("Traducción: \(translator.result)")
}
    
