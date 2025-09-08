//
//  Message.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-09-08.
//

import Foundation
import SwiftData
import CoreLocation

@Model
class Message{
    var id:UUID
    var content:String
    var date:Date
    var userEmail:String
    init( content: String, userEmail: String) {
        self.id = UUID()
        self.content = content
        self.date = Date()
        self.userEmail = userEmail
    }
}
