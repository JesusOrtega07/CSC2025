//
//  LogIn.swift
//  CSC2025
//
//  Created by Dan Figueroa on 03/10/25.
//
import SwiftUI

struct LogIn: View {
    @StateObject private var viewModel = LogInViewModel()
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var languageManager: LanguageManager
    @EnvironmentObject var groupManager: GroupManager
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    
    // MARK: - Computed Properties para Traducciones
    private var currentTranslation: [String: String] {
        infoIdiomas.first { $0.idioma == languageManager.selectedIdioma }?.traducciones ?? [:]
    }
    
    private var loginTitle: String {
        currentTranslation["login_title"] ?? "Registro en MatchÜp"
    }
    
    private var slogan: String {
        currentTranslation["slogan"] ?? "Las barreras solo existen en nuestra mente"
    }
    
    private var emailLabel: String {
        currentTranslation["email"] ?? "Correo"
    }
    
    private var passwordLabel: String {
        currentTranslation["password"] ?? "Contraseña"
    }
    
    private var loginButtonText: String {
        currentTranslation["login"] ?? "Iniciar Sesión"
    }
    
    private var noAccountText: String {
        currentTranslation["no_account"] ?? "¿No tienes una cuenta?"
    }
    
    private var joinText: String {
        currentTranslation["join"] ?? "ÚNETE"
    }

    // MARK: - Body
    var body: some View {
        NavigationStack {
            if viewModel.isLoggedIn {
                loggedInView
            } else {
                loginFormView
            }
        }
    }
}

// MARK: - Main Views
extension LogIn {
    private var loggedInView: some View {
        CustomTabView()
            .environmentObject(userManager)
            .environmentObject(LanguageManager())
            .environmentObject(groupManager)
            .transition(.move(edge: .trailing))
    }
    
    private var loginFormView: some View {
        BackgroundView(imageName: "fondoMex") { geo in
            ZStack {
                loginCard(geo: geo)
                logoView(geo: geo)
                languagePickerView(geo: geo)
            }
        }
        .onAppear {
            setupAccessibility()
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage)
        }
    }
}

// MARK: - Login Card Components
extension LogIn {
    private func loginCard(geo: GeometryProxy) -> some View {
        Rectangle()
            .overlay(
                cardContent(geo: geo)
            )
            .foregroundColor(.white)
            .frame(width: geo.size.width * 0.92, height: geo.size.height * 0.60)
            .cornerRadius(geo.size.width * 0.07)
            .position(x: geo.size.width / 2, y: geo.size.height * 0.55)
    }
    
    private func cardContent(geo: GeometryProxy) -> some View {
        VStack(spacing: geo.size.height * 0.024) {
            titleSection(geo: geo)
            emailSection(geo: geo)
            passwordSection(geo: geo)
            loginButton(geo: geo)
            registrationLink(geo: geo)
        }
    }
}

// MARK: - Sections
extension LogIn {
    private func titleSection(geo: GeometryProxy) -> some View {
        VStack(spacing: geo.size.height * 0.024) {
            Text(loginTitle)
                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.055))
                .foregroundColor(.black)
                .bold()
                .accessibilityAddTraits(.isHeader)
                .accessibilityLabel(loginTitle)
            
            Text(slogan)
                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.025))
                .foregroundColor(.black)
                .bold()
                .padding(.bottom, geo.size.width * 0.05)
                .accessibilityLabel(slogan)
        }
    }
    
    private func emailSection(geo: GeometryProxy) -> some View {
        VStack(spacing: 0) {
            Text(emailLabel)
                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                .foregroundColor(.black)
                .bold()
                .frame(width: geo.size.width * 0.8, alignment: .leading)
                .accessibilityHidden(true)
            
            CustomTextField(
                placeholder: "ejemplo@gmail.com",
                text: $viewModel.email,
                type: .normal,
                backgroundColor: .white,
                foregroundColor: .black,
                tittleColor: .black,
                cornerRadius: geo.size.width * 0.025,
                height: geo.size.height * 0.065,
                width: .infinity
            )
            .padding(.horizontal)
            .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)
            .accessibilityLabel(emailLabel)
            .accessibilityHint("Ingresa tu dirección de correo electrónico")
        }
    }
    
    private func passwordSection(geo: GeometryProxy) -> some View {
        VStack(spacing: 0) {
            Text(passwordLabel)
                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.035))
                .foregroundColor(.black)
                .bold()
                .frame(width: geo.size.width * 0.8, alignment: .leading)
                .accessibilityHidden(true)
            
            CustomTextField(
                placeholder: "********",
                text: $viewModel.password,
                type: .secure,
                backgroundColor: .white,
                foregroundColor: .black,
                tittleColor: .black,
                cornerRadius: geo.size.width * 0.025,
                height: geo.size.height * 0.065,
                width: .infinity
            )
            .padding(.horizontal)
            .shadow(color: .gray, radius: geo.size.width * 0.01, x: 0, y: geo.size.height * 0.005)
            .padding(.bottom, geo.size.width * 0.03)
            .accessibilityLabel(passwordLabel)
            .accessibilityHint("Ingresa tu contraseña")
        }
    }
    
    private func loginButton(geo: GeometryProxy) -> some View {
        CustomButton(
            action: {
                viewModel.login(userManager: userManager)
            },
            style: .standard(
                fontColor: .white,
                backgroundColor: .verdeMexicano,
                buttonName: loginButtonText,
                fontName: FontUtility.rammetto.name,
                fontSize: geo.size.width * 0.04,
                width: geo.size.width * 0.45,
                height: geo.size.height * 0.06
            )
        )
        .accessibilityLabel(loginButtonText)
        .accessibilityHint("Inicia sesión con tu correo y contraseña")
        .accessibilityAddTraits(.isButton)
    }
    
    private func registrationLink(geo: GeometryProxy) -> some View {
        HStack(spacing: geo.size.width * 0.01) {
            Text(noAccountText)
                .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.030))
                .foregroundColor(.black)
                .accessibilityHidden(true)
            
            NavigationLink(destination: Register()) {
                Text(joinText)
                    .font(.custom(FontUtility.rammetto.name, size: geo.size.width * 0.030))
                    .foregroundColor(.moradoMexicano)
            }
            .accessibilityLabel(joinText)
            .accessibilityHint("Navega a la pantalla de registro para crear una nueva cuenta")
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(noAccountText) \(joinText)")
        .accessibilityHint("Navega a la pantalla de registro para crear una nueva cuenta")
    }
}

// MARK: - Other UI Components
extension LogIn {
    private func logoView(geo: GeometryProxy) -> some View {
        Logo(
            style: .horizontal(
                imageName: "mascotaMex",
                title: "MatchÜp",
                imageWidth: geo.size.width * 0.5,
                imageHeight: geo.size.height * 0.34,
                fontSize: geo.size.width * 0.085,
                spacing: geo.size.height * -0.08,
                titleColor: .white,
                shadowEnabled: true,
                animationEnabled: true
            )
        )
        .position(x: geo.size.width * 0.42, y: geo.size.height * 0.17)
        .accessibilityLabel("Logo de MatchÜp")
        .accessibilityAddTraits(.isImage)
        .accessibilityAddTraits(.isHeader)
        .accessibilityFocused($isScreenFocused)
    }
    
    private func languagePickerView(geo: GeometryProxy) -> some View {
        VStack {
            HStack {
                Spacer()
                LanguagePicker(selectedLanguage: $languageManager.selectedIdioma)
                    .padding(.trailing, geo.size.width * 0.23)
                    .padding(.top, geo.size.height * 0)
                    .accessibilityLabel("Selector de idioma")
                    .accessibilityHint("Cambia el idioma de la aplicación")
            }
            Spacer()
        }
    }
}

// MARK: - Helper Methods
extension LogIn {
    private func setupAccessibility() {
        guard !hasAnnounced else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            isScreenFocused = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                UIAccessibility.post(
                    notification: .announcement,
                    argument: "Pantalla de inicio de sesión. Ingresa tu correo electrónico y contraseña para acceder a MatchÜp"
                )
                hasAnnounced = true
            }
        }
    }
}

// MARK: - Preview
#Preview {
    LogIn()
        .environmentObject(UserManager())
        .environmentObject(LanguageManager())
        .environmentObject(GroupManager(userManager: UserManager()))
}
