//
//  MessageView.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import SwiftUI
import SwiftData

struct MessageView: View {
    @Query(sort: \Message.date, order: .reverse) var messages: [Message]
    var body: some View {
        NavigationView{
            if messages.isEmpty{
                ContentUnavailableView(
                       "No messages yet",
                       systemImage: "envelope.open",
                       description: Text("Vos messages sauvegardés apparaîtront ici.")
                   )
            }
            else
            {
                List(messages) { message in
                    VStack(alignment: .leading) {
                        Text(message.content)
                            .font(.body)
                        Text("from: \(message.userEmail)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("\(message.date.formatted(date: .abbreviated, time: .shortened))")
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                }
                
                .navigationTitle("Messages")
            }
        }
    }
}

#Preview {
    MessageView()
}
