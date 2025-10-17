//
//  VoiceOverAccessible.swift
//  CSC2025
//
//  Created by Dan Figueroa on 16/10/25.
//
import SwiftUI
internal import Combine

struct VoiceOverAccessible: ViewModifier {
    let label: String
    let hint: String?
    let traits: AccessibilityTraits
    let isHeader: Bool
    let isButton: Bool
    let isSelected: Bool
    
    init(
        label: String,
        hint: String? = nil,
        traits: AccessibilityTraits = [],
        isHeader: Bool = false,
        isButton: Bool = false,
        isSelected: Bool = false
    ) {
        self.label = label
        self.hint = hint
        self.traits = traits
        self.isHeader = isHeader
        self.isButton = isButton
        self.isSelected = isSelected
    }
    
    func body(content: Content) -> some View {
        content
            .accessibilityLabel(label)
            .accessibilityHint(hint ?? "")
            .accessibilityAddTraits(accessibilityTraits)
    }
    
    private var accessibilityTraits: AccessibilityTraits {
        var traits = self.traits
        if isHeader { traits.insert(.isHeader) }
        if isButton { traits.insert(.isButton) }
        if isSelected { traits.insert(.isSelected) }
        return traits
    }
}

extension View {
    func voiceOverAccessible(
        label: String,
        hint: String? = nil,
        traits: AccessibilityTraits = [],
        isHeader: Bool = false,
        isButton: Bool = false,
        isSelected: Bool = false
    ) -> some View {
        self.modifier(VoiceOverAccessible(
            label: label,
            hint: hint,
            traits: traits,
            isHeader: isHeader,
            isButton: isButton,
            isSelected: isSelected
        ))
    }
}
struct ScreenAnnouncer: ViewModifier {
    let announcement: String
    let condition: Bool
    @State private var hasAnnounced = false
    
    func body(content: Content) -> some View {
        content
            .onAppear {
                guard condition && !hasAnnounced else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    UIAccessibility.post(notification: .screenChanged, argument: announcement)
                    UIAccessibility.post(notification: .announcement, argument: announcement)
                    hasAnnounced = true
                }
            }
    }
}

extension View {
    func announceScreen(_ announcement: String, when condition: Bool = true) -> some View {
        self.modifier(ScreenAnnouncer(announcement: announcement, condition: condition))
    }
}

class AccessibilityFocusManager: ObservableObject {
    @Published var focusedElement: String?
    
    func focusOn(_ element: String) {
        focusedElement = element
    }
}
