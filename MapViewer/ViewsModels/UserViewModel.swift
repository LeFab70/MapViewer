//
//  UserViewModel.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import Foundation
import Observation
import CoreLocation
@Observable
public class UserViewModel: ObservableObject {
    static let shared = UserViewModel()
    var users: [UserMap] = [
            UserMap(
                name: "Alice",
                email: "alice@gmail.com",
                github: "https://github.com/alice",
                avatar: "person.circle",
                location: CLLocationCoordinate2D(latitude: 45.514416, longitude: -73.573726)
            ),
            UserMap(
                name: "Peter Bob",
                email: "peter@gmail.com",
                github: "https://github.com/peter",
                avatar: "person.circle.fill",
                location: CLLocationCoordinate2D(latitude: 40.742604, longitude: -74.034682)
            ),
            UserMap(
                name: "Neymar",
                email: "neymar@gmail.com",
                github: "https://github.com/neymar",
                avatar: "person.crop.circle",
                location: CLLocationCoordinate2D(latitude: -23.951684, longitude: -46.330743)
            ),
            
        ]
}
