//
//  UserDetails.swift
//  MapViewer
//
//  Created by Fabrice Kouonang on 2025-08-28.
//

import SwiftUI
import CoreLocation
import SwiftData
struct UserDetails: View {
    let user:UserMap
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @State private var messageText:String=""
    var body: some View {
        VStack{
            Image(systemName:user.avatar)
                .resizable()
                .frame(width: 100, height: 100)
                .padding(.bottom)
            Text(user.name)
                .font(.title)
            Text(user.email)
                .font(.body)
                .foregroundColor(.secondary)
                .padding(.top)
            Link("GitHub Profile",destination: URL(string: user.github)!)
                .font(.body)
                .foregroundColor(.blue)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(5)
            Divider().padding(.vertical)
            
            TextField("Send Message", text: $messageText, axis: .vertical)
                           .lineLimit(3, reservesSpace: true)
                           .padding()
                           .background(Color.gray.opacity(0.1))
                           .cornerRadius(8)
                           .padding(.horizontal)
                       
                       Button("Send message") {
                           let newMessage = Message(content: messageText, userEmail: user.email)
                           context.insert(newMessage)
                           do {
                               try context.save()
                               messageText = ""
                               dismiss()
                           } catch {
                               print("Erreur sauvegarde:", error)
                           }
                       }
                       .padding()
                       .background(Color.blue)
                       .foregroundColor(.white)
                       .cornerRadius(8)
            Spacer()
                       
                       Button("Fermer") {
                           dismiss()
                       }
                       .padding()
                       .background(Color.blue)
                       .foregroundColor(.white)
                       .cornerRadius(8)
            
        }
        .padding()
    }
}

#Preview {
    UserDetails(user: UserMap(name: "test", email: "test@test.com", github: "https://github.com/test", avatar: "person.circle", location: CLLocationCoordinate2D(latitude: 0, longitude: 0)))
}
