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
    @StateObject private var locationManager = LocationManager()
    
    @State private var currentGroups: [GroupModel] = []
    @State private var isUpdatingGroups = false
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.moradoMexicano.opacity(0.2)
                    .ignoresSafeArea()
                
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
                
                Eslogan(
                    imageNames: ["nous26","somos26", "we are"],
                    size: 250,
                    duration: 2.5
                ).position(x: geo.size.width / 2, y: geo.size.height * 0.15)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        SearchBarComponent()
                            .padding(.top, geo.size.height * 0.02)
                            .padding(.bottom, geo.size.height * 0.03)

                        Text("Conecta con:")
                            .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.070))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, geo.size.width * 0.05)
                    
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
                            }
                        }
                        .padding(.top, 5)
                        .padding(.bottom, geo.size.height * 0.03)
                        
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
                            
                            if let userLocation = locationManager.userLocation, !isUpdatingGroups {
                                GroupsOverlayView(
                                    groups: currentGroups,
                                    userLocation: (userLocation.latitude, userLocation.longitude),
                                    groupManager: groupManager,
                                    auraSize: geo.size.width * 0.45,
                                    filterChanged: viewModel.filterChanged
                                )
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
                                    }
                                }
                                .padding(.horizontal, geo.size.width * 0.05)
                                .padding(.vertical, 20)
                            }

                            Text("Partidos")
                                .font(.custom(FontUtility.bold.name, size: geo.size.width * 0.060))
                                .foregroundColor(.black)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal, geo.size.width * 0.05)
                            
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
                    }
                    Spacer()
                }.padding(.trailing, geo.size.height * 0.02)
            }
        }
        .onAppear {
            locationManager.requestLocationPermission()
            currentGroups = getFilteredGroups()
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
    }
    
    private func updateGroupsWithAnimation() {
        withAnimation(.easeInOut(duration: 0.3)) {
            isUpdatingGroups = true
            currentGroups = getFilteredGroups()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            isUpdatingGroups = false
        }
    }
    
    private func getFilteredGroups() -> [GroupModel] {
        switch viewModel.selectedFilter {
        case "Cerca de ti":
            if let userLocation = locationManager.userLocation {
                return groupManager.getGroupsSortedByDistance(
                    from: (userLocation.latitude, userLocation.longitude)
                ).prefix(4).map { $0 }
            } else {
                return Array(groupManager.groups.prefix(4))
            }
        case "Amigos":
            if let currentUser = userManager.currentUser {
                return groupManager.getGroupsForUser(currentUser)
            } else {
                return []
            }
        case "Todos":
            return groupManager.groups
        default:
            return groupManager.groups
        }
    }
}

struct FilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.custom(FontUtility.medium.name, size: 12))
                .foregroundColor(isSelected ? .white : .black)
                .frame(width: 100, height: 28)
                .background(isSelected ? Color.moradoMexicano : Color.moradoMexicano.opacity(0.15))
                .cornerRadius(8)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ViewPrincipal()
        .environmentObject(UserManager())
        .environmentObject(GroupManager(userManager: UserManager()))
        .environmentObject(ViewPrincipalViewModel())
        .environmentObject(LanguageManager())
}
