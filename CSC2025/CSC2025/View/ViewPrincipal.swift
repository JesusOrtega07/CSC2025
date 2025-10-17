//
//  ViewPrincipal.swift
//  CSC2025
//
//  Created by Dan Figueroa on 06/10/25.
//
import SwiftUI
internal import _LocationEssentials

struct ViewPrincipal: View {
    @State private var mostrarCamara = false
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var groupManager: GroupManager
    @EnvironmentObject var viewModel: ViewPrincipalViewModel
    @StateObject private var partidosViewModel = PartidosViewModel()
    @EnvironmentObject var languageManager: LanguageManager
    @StateObject public var locationManager = LocationManager()
    
    @State public var currentGroups: [GroupModel] = []
    @State public var isUpdatingGroups = false
    
    @AccessibilityFocusState private var isScreenFocused: Bool
    @State private var hasAnnounced = false
    @EnvironmentObject var accessibilityManager: AccessibilityFocusManager
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.2)
                    .ignoresSafeArea()
                    .accessibilityHidden(true)
                
                CustomUserProfile(
                    style: .welcomeCard(
                        username: userManager.currentUser?.name ?? viewModel.username,
                        borderColor: .verdeMexicano,
                        textSize: 18,
                        imageName: userManager.currentUser?.profileIconName ?? viewModel.userImage
                    )
                )
                .padding(.bottom, geo.size.height * 0.9)
                .padding(.trailing, geo.size.height * 0.19)
                .voiceOverAccessible(
                                    label: "Bienvenido \(userManager.currentUser?.name ?? viewModel.username)",
                                    isHeader: true
                                )
                
                Eslogan(
                    imageNames: ["nous26","somos26", "we are"],
                    size: 250,
                    duration: 2.5
                ).position(x: geo.size.width / 2, y: geo.size.height * 0.15)
                    .voiceOverAccessible(
                                        label: "Eslogan de MatchÜp: Nous, Somos, We Are",
                                        traits: .isImage
                                    )

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        SearchBarComponent(searchText: $viewModel.text, action: {})
                            .padding(.top, geo.size.height * 0.02)
                            .padding(.bottom, geo.size.height * 0.03)
                            .voiceOverAccessible(
                                                            label: "Buscar",
                                                            hint: "Escribe para buscar grupos, usuarios o eventos",
                                                            isButton: true
                                                        )

                        Text("Conecta con:")
                            .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.070))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, geo.size.width * 0.05)
                            .voiceOverAccessible(
                                                            label: "Conecta con",
                                                            isHeader: true
                                                        )
                    
                        HStack(spacing: 30) {
                            ForEach(["Cerca de ti", "Amigos", "Todos"], id: \.self) { title in
                                FilterButton(
                                    title: title,
                                    isSelected: viewModel.selectedFilter == title,
                                    action: {
                                        viewModel.selectFilter(title)
                                        updateGroupsWithAnimation()
                                    }
                                )
                                .voiceOverAccessible(
                                                                    label: "Filtro \(title)",
                                                                    hint: "Activa este filtro para ver grupos \(title.lowercased())",
                                                                    isButton: true,
                                                                    isSelected: viewModel.selectedFilter == title
                                                                )
                            }
                        }
                        .padding(.top, 5)
                        .padding(.bottom, geo.size.height * 0.03)
                        .accessibilityElement(children: .contain)
                        
                        ZStack {
                            CustomUserProfile(
                                style: .auraProfile(
                                    imageName: userManager.currentUser?.profileIconName ?? viewModel.userImage,
                                    auraColors: [
                                        .verdeMexicano,
                                        .verdeMexicano.opacity(0.8),
                                        .verdeMexicano.opacity(0.6)
                                    ],
                                    size: geo.size.width * 0.45
                                )
                            )
                            .accessibilityLabel("Tu perfil con aura")
                            .accessibilityHint("Muestra tu presencia y grupos cercanos")
                            
                            if let userLocation = locationManager.userLocation, !isUpdatingGroups {
                                GroupsOverlayView(
                                    groups: currentGroups,
                                    userLocation: (userLocation.latitude, userLocation.longitude),
                                    groupManager: groupManager,
                                    auraSize: geo.size.width * 0.45,
                                    filterChanged: viewModel.filterChanged
                                )
                                .accessibilityLabel("Grupos disponibles: \(currentGroups.count)")
                                .accessibilityHint("Explora los grupos que están cerca de ti")
                            }
                            
                            VStack {
                                Spacer()
                                CustomButton(
                                    action: {
                                        viewModel.exploreButtonTapped()
                                    },
                                    style: .standard(
                                        fontColor: .white,
                                        backgroundColor: .moradoMexicano,
                                        buttonName: "Explorar",
                                        fontName: FontUtility.bold.name,
                                        fontSize: 18,
                                        width: 140,
                                        height: 45
                                    )
                                )
                                .voiceOverAccessible(
                                                                    label: "Descubre más características",
                                                                    isHeader: true
                                                                )
                            }
                        }
                        .frame(height: geo.size.width * 0.65)
                        .padding(.bottom, geo.size.height * 0.03)

                        VStack(alignment: .leading, spacing: 15) {
                            Text("Descubre más")
                                .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.060))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.05)
                                .accessibilityAddTraits(.isHeader)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 15) {
                                    ForEach(viewModel.featureItems.indices, id: \.self) { index in
                                        let item = viewModel.featureItems[index]
                                        CustomRectangle(
                                            estilo: .info(
                                                imagen: item.imagen,
                                                texto: item.texto,
                                                fondo: item.fondo,
                                                tamaño: CGSize(width: 280, height: 120),
                                                action: {
                                                    viewModel.handleFeatureSelection(index)
                                                }
                                            )
                                        )
                                        .voiceOverAccessible(
                                                                                    label: item.texto,
                                                                                    hint: "Doble tap para explorar \(item.texto)",
                                                                                    isButton: true
                                                                                )
                                    }
                                }
                                .padding(.horizontal, geo.size.width * 0.05)
                                .padding(.vertical, 20)
                                .voiceOverAccessible(
                                                                label: "Características destacadas",
                                                                hint: "Desliza horizontalmente para explorar más opciones"
                                                            )
                            }
                            .accessibilityLabel("Sección de características")
                            .accessibilityHint("Desliza horizontalmente para explorar más opciones")

                            Text("Partidos")
                                .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.060))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.05)
                                .voiceOverAccessible(
                                                                    label: "Próximos partidos",
                                                                    isHeader: true
                                                                )
                            
                            CustomRectangle(
                                estilo: .partidos(
                                    partidos: partidosViewModel.partidos.prefix(3).map { partido in
                                        CustomRectangle.Partido(
                                            equipoLocal: partido.equipoLocal,
                                            equipoVisitante: partido.equipoVisitante,
                                            action: { partidosViewModel.seleccionarPartido(partido) }
                                        )
                                    },
                                    fondo: Color.moradoMexicano,
                                    tamaño: CGSize(width: 370, height: 130),
                                    onPartidoSelected: { partido in
                                        if let partidoSeleccionado = partidosViewModel.partidos.first(where: {
                                            $0.equipoLocal == partido.equipoLocal && $0.equipoVisitante == partido.equipoVisitante
                                        }) {
                                            partidosViewModel.seleccionarPartido(partidoSeleccionado)
                                        }
                                    }
                                )
                            )
                            .padding(.horizontal, geo.size.width * 0.05)
                            .voiceOverAccessible(
                                                            label: "Lista de partidos próximos",
                                                            hint: "Explora los partidos disponibles y selecciona uno para ver detalles"
                                                        )
                        }
                    }
                    .frame(width: geo.size.width)
                    .padding(.bottom, geo.size.height * 0.07)
                }
                .padding(.top, geo.size.height * 0.19)
                
                VStack {
                    HStack {
                        Spacer()
                        LanguagePicker(selectedLanguage: $languageManager.selectedIdioma)
                            .padding(.top, geo.size.height * 0.006)
                            .accessibilityLabel("Selector de idioma")
                            .accessibilityHint("Cambia el idioma de la aplicación")
                    }
                    Spacer()
                }.padding(.trailing, geo.size.height * 0.02)
            }
        }
        .onAppear {
            locationManager.requestLocationPermission()
            currentGroups = getFilteredGroups()
            
            guard !hasAnnounced else { return }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                isScreenFocused = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    UIAccessibility.post(
                        notification: .announcement,
                        argument: "Pantalla principal de MatchÜp. Conecta con personas cerca de ti, explora grupos y descubre partidos"
                    )
                    hasAnnounced = true
                }
            }
        }
        .onChange(of: viewModel.selectedFilter) { oldValue, newValue in
            updateGroupsWithAnimation()
        }
        .onChange(of: locationManager.userLocation) { oldValue, newValue in
            if newValue != nil {
                updateGroupsWithAnimation()
            }
        }
        .fullScreenCover(isPresented: $viewModel.showChatView) {
            ChatView()
        }
        .fullScreenCover(isPresented: $partidosViewModel.mostrarPartidoDetalle) {
            if let partido = partidosViewModel.partidoSeleccionado {
                Partido(partido: partido)
            }
        }
        .fullScreenCover(isPresented: $mostrarCamara) {
            CaptureView()
            }
            .onReceive(NotificationCenter.default.publisher(for: Notification.Name("AbrirCamara"))) { _ in
                mostrarCamara = true
            }
            .announceScreen("Pantalla principal. Bienvenido a MatchÜp. Conecta con personas cerca de ti, explora grupos y descubre partidos deportivos")
    }
}
#Preview {
    ViewPrincipal()
        .environmentObject(UserManager())
        .environmentObject(GroupManager(userManager: UserManager()))
        .environmentObject(ViewPrincipalViewModel())
        .environmentObject(LanguageManager())
}
