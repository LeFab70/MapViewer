//
//  LocationManager.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import Foundation
import CoreLocation
import Observation

@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {
    
    static let shared = LocationManager()
    private let locationManager = CLLocationManager()
     var location: CLLocationCoordinate2D?
     var status: CLAuthorizationStatus = .notDetermined
    override init() {
        super.init()
        self.locationManager.delegate = self
        self.locationManager.desiredAccuracy = kCLLocationAccuracyBest
        self.requestAuthorization()
//        self.locationManager.requestWhenInUseAuthorization()
    }
    func requestAuthorization() {
        self.locationManager.requestWhenInUseAuthorization() //autorisation
        self.locationManager.startUpdatingLocation() // des que autorisation accordée mettre a jour la position
    }
}
extension LocationManager {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard !locations.isEmpty else {return}
        //print(locations.last?.coordinate ?? "")
        locationManager.stopUpdatingLocation( )
    }
}

extension LocationManager {
    func locationManager(_ manager: CLLocationManager, didchangeAuthorization status: CLAuthorizationStatus) {
        self.status = status
       if status == .authorizedWhenInUse {
            self.locationManager.startUpdatingLocation()
        }
        else {
            self.locationManager.stopUpdatingLocation()
        }
    }
}
