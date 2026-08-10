//
//  User.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import Foundation

struct User: Decodable, Hashable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
    
}
