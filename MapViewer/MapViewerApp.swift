//
//  MapViewerApp.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import SwiftUI
import SwiftData
@main
struct MapViewerApp: App {
    let container: ModelContainer = {
        let schema=Schema([Message.self])
        let container=try! ModelContainer(for:schema,configurations: [])
        return container
    }()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(container)
        }
    }
}
