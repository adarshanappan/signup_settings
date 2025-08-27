//
//  ApiModel.swift
//  ApisCh
//
//  Created by subin kurian on 26/08/25.
//

import Foundation

struct User: Codable,Identifiable {
    let id: Int
    let name: String
    let email: String
    let body:String
    
}
