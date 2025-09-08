//
//  UserMap.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import Foundation
import CoreLocation
struct UserMap:Identifiable{
    let id=UUID()
    let name:String
    let email:String
    let github:String
    let avatar:String
    let location:CLLocationCoordinate2D //pour avoir la latitude et longidute
}
