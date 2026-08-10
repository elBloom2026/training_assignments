//
//  Post.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import Foundation

struct Post: Decodable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
