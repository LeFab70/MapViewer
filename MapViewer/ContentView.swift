//
//  ContentView.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import SwiftUI
import SwiftData
struct ContentView: View {
    var location=LocationManager.shared
    @Query(sort: \Message.date, order: .reverse) var messages: [Message]
    var body: some View {
        TabView {
            MapView()
                .tabItem {
                    //Image(systemName: "map")                 
                    Label("Map", systemImage: "map")
                }
            
            MessageView()
                .tabItem {
                   //Image(systemName: "message")
                   Label("Message", systemImage: "message")
                }
                .badge(messages.count)
            
        }
        
    }
}

#Preview {
    ContentView()
}
