//
//  ApiVm.swift
//  ApisCh
//
//  Created by subin kurian on 26/08/25.
//

import Foundation
import SwiftUI
//func fetchData() async -> (Int, String, String,String)?/*[User]*/ {
//    let url = "https://dummy-json.mock.beeceptor.com/comments"
//    guard let url = URL(string: url) else {
//        return nil
//    }
//    do {
//        let (data, _) = try await URLSession.shared.data(from: url)
//        let users = try JSONDecoder().decode([User].self, from: data)
//        return users.first.map { ($0.id, $0.name, $0.email, $0.body) }
////        let (data, _) = try await URLSession.shared.data(from: url)
////             let users = try JSONDecoder().decode([User].self, from: data)
////             return users
//    } catch {
//        print("Decoding error:", error)
//        return nil
//    }
//}
//
func fetchData() async -> [User] {
    guard let url = URL(string: "https://dummy-json.mock.beeceptor.com/comments") else { return [] }
    do {
        let (data, _) = try await URLSession.shared.data(from: url)
        let users = try JSONDecoder().decode([User].self, from: data)
        return users
    } catch {
        print("Decoding error:", error)
        return []
    }
}
