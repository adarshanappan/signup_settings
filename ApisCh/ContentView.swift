//
//  ContentView.swift
//  ApisCh
//
//  Created by subin kurian on 26/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var users: [User] = []

//    @State private var id: Int?
//    @State private var name: String?
//    @State private var email: String?
//    @State private var bodyText: String?  // renamed to avoid clash with View.body
    
//    var body: some View {
//        VStack(alignment: .leading) {
//            if let name = name { Text(name).font(.headline) }
//            if let email = email { Text(email).font(.subheadline) }
//            if let bodyText = bodyText { Text(bodyText).font(.body) }
//        }
//        .task {
//            if let (id, name, email, body) = await fetchData() {
//                self.id = id
//                self.name = name
//                self.email = email
//                self.bodyText = body
//            }
//        }
    var body: some View {
          List(users) { user in
              VStack(alignment: .leading, spacing: 5) {
                  Text(String(user.id))
                  Text(user.name).font(.headline)
                  Text(user.email).font(.subheadline)
                  Text(user.body).font(.body)
              }
              .padding(.vertical, 10)
          }
          .task {
              self.users = await fetchData()
          }
      }
        
    }
//}

#Preview {
    ContentView()
}
