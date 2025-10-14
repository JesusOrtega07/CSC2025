//
//  MapAnnotations.swift
//  CSC2025
//
//  Created by Dan Figueroa on 13/10/25.
//

import Foundation
import SwiftUI
import MapKit

// MARK: - Annotations
class UserAnnotation: NSObject, MKAnnotation {
    var coordinate: CLLocationCoordinate2D
    let user: User
    let isCurrentUser: Bool
    
    var title: String? {
        return user.name
    }
    
    var subtitle: String? {
        return user.hasDisability ? "Con discapacidad" : "Sin discapacidad"
    }
    
    init(coordinate: CLLocationCoordinate2D, user: User, isCurrentUser: Bool) {
        self.coordinate = coordinate
        self.user = user
        self.isCurrentUser = isCurrentUser
    }
}

class GroupAnnotation: NSObject, MKAnnotation {
    var coordinate: CLLocationCoordinate2D
    let group: GroupModel
    
    var title: String? {
        return group.name
    }
    
    var subtitle: String? {
        return "\(group.members.count) miembros • \(group.language.displayName)"
    }
    
    init(coordinate: CLLocationCoordinate2D, group: GroupModel) {
        self.coordinate = coordinate
        self.group = group
    }
}

class EstadioAnnotation: NSObject, MKAnnotation {
    var coordinate: CLLocationCoordinate2D
    let estadio: Estadio
    
    var title: String? {
        return estadio.nombre
    }
    
    var subtitle: String? {
        return estadio.ciudad
    }
    
    init(coordinate: CLLocationCoordinate2D, estadio: Estadio) {
        self.coordinate = coordinate
        self.estadio = estadio
    }
}

// MARK: - Annotation Views
class GroupAnnotationView: MKAnnotationView {
    private var hostingController: UIHostingController<GroupProfilePicture>?
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, group: GroupModel) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 60, height: 60)
        self.backgroundColor = .clear
        setupGroupView(group: group)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    private func setupGroupView(group: GroupModel) {
        let groupProfile = GroupProfilePicture(
            members: group.members,
            size: 50,
            maxVisibleMembers: 4
        )
        
        let hostingController = UIHostingController(rootView: groupProfile)
        hostingController.view.backgroundColor = .clear
        hostingController.view.frame = self.bounds
        
        
        self.addSubview(hostingController.view)
        self.hostingController = hostingController
    }
    
    func updateGroup(_ group: GroupModel) {
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupGroupView(group: group)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
    }
}

class EstadioAnnotationView: MKAnnotationView {
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, estadio: Estadio) {
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 35, height: 35)
        self.backgroundColor = .clear
        setupEstadioView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupEstadioView()
    }
    
    private func setupEstadioView() {
        let circleView = UIView(frame: self.bounds)
        circleView.backgroundColor = .gray
        circleView.layer.cornerRadius = self.bounds.width / 2
        circleView.layer.masksToBounds = true
        circleView.alpha = 0.4
        
        let imageView = UIImageView(
            image: UIImage(named: "estadio ")?
                .withTintColor(.white, renderingMode: .alwaysOriginal)
        )
        imageView.frame = self.bounds.insetBy(dx: 5, dy: 5)
        imageView.contentMode = .scaleAspectFit
        
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowRadius = 3
        self.layer.shadowOpacity = 0.3
        
        self.addSubview(circleView)
        self.addSubview(imageView)
    }
}

class CurrentUserAnnotationView: MKAnnotationView {
    private var hostingController: UIHostingController<CustomUserProfile>?
    private var currentImageName: String
    
    init(annotation: MKAnnotation?, reuseIdentifier: String?, userImageName: String = "user1") {
        self.currentImageName = userImageName
        super.init(annotation: annotation, reuseIdentifier: reuseIdentifier)
        self.frame = CGRect(x: 0, y: 0, width: 80, height: 80)
        self.backgroundColor = .clear
        setupAuraView()
    }
    
    required init?(coder aDecoder: NSCoder) {
        self.currentImageName = "user1"
        super.init(coder: aDecoder)
        setupAuraView()
    }
    
    private func setupAuraView() {
        let auraProfile = CustomUserProfile(
            style: .auraProfile(
                imageName: currentImageName,
                auraColors: [.blue, .blue.opacity(0.8), .blue.opacity(0.6)],
                size: 40
            )
        )
        
        let hostingController = UIHostingController(rootView: auraProfile)
        hostingController.view.backgroundColor = .clear
        hostingController.view.frame = self.bounds
        
        self.addSubview(hostingController.view)
        self.hostingController = hostingController
    }
    
    func updateImage(_ imageName: String) {
        currentImageName = imageName
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupAuraView()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        hostingController?.willMove(toParent: nil)
        hostingController?.view.removeFromSuperview()
        hostingController = nil
        setupAuraView()
    }
}
