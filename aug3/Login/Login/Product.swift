//
//  Product.swift
//  Login
//
//  Created by Elchanan Bloom on 8/4/26.
//

import Foundation
import SwiftUI

//name, icon, price, desc, rating

struct Product: Identifiable, Hashable {
    let id: Int
    let name: String
    let icon: String
    let iconColor: Color
    let price: Double
    let desc: String
    let rating: Int
}

let sampleProducts: [Product] = [
    Product(
        id: 1,
        name: "Wireless Headphones",
        icon: "headphones",
        iconColor: .blue,
        price: 199.99,
        desc: "Active noise-canceling over-ear headphones with spatial audio.",
        rating: 5
    ),
    Product(
        id: 2,
        name: "Smart Watch",
        icon: "applewatch",
        iconColor: .red,
        price: 299.50,
        desc: "Track your fitness, heart rate, and daily notifications seamlessly.",
        rating: 4
    ),
    Product(
        id: 3,
        name: "Pro Laptop",
        icon: "laptopcomputer",
        iconColor: .yellow,
        price: 1299.00,
        desc: "High-performance laptop built for creative professionals and developers.",
        rating: 5
    ),
    Product(
        id: 4,
        name: "Ergonomic Mouse",
        icon: "computermouse",
        iconColor: .green,
        price: 49.99,
        desc: "Wireless mouse designed for all-day wrist comfort and precision tracking.",
        rating: 4
    ),
    Product(
        id: 5,
        name: "Game Controller",
        icon: "gamecontroller",
        iconColor: .orange,
        price: 69.99,
        desc: "Precision bluetooth controller compatible with multiple platforms.",
        rating: 5
    ),
    Product(
        id: 6,
        name: "DSLR Camera",
        icon: "camera.fill",
        iconColor: .purple,
        price: 849.00,
        desc: "Capture stunning 4K video and high-resolution crystal clear photos.",
        rating: 5
    ),
    Product(
        id: 7,
        name: "Smart Speaker",
        icon: "homepod.fill",
        iconColor: .pink,
        price: 99.00,
        desc: "Room-filling high fidelity audio with built-in voice assistant support.",
        rating: 4
    ),
    Product(
        id: 8,
        name: "Tablet Device",
        icon: "ipad",
        iconColor: .gray,
        price: 499.99,
        desc: "Ultra-thin display powerhouse ideal for sketching, reading, and streaming.",
        rating: 5
    ),
    Product(
        id: 9,
        name: "External SSD",
        icon: "externaldrive.fill",
        iconColor: .gray,
        price: 129.99,
        desc: "Blazing fast read/write speeds packaged in a rugged pocket-sized design.",
        rating: 4
    ),
    Product(
        id: 10,
        name: "Desk Smartphone Stand",
        icon: "iphone.gen3",
        iconColor: .gray,
        price: 25.00,
        desc: "Weighted aluminum stand to keep your device angled perfectly on your desk.",
        rating: 3
    )
]
