//
//  ProductLogic.swift
//  Login
//
//  Created by Elchanan Bloom on 8/7/26.
//
import Foundation
import SwiftUI
import Combine

class ProductLogic: ObservableObject {
    @Published var quantity: Int = 1
    
    init() {
    }
    
    func increment() {
        quantity += 1
    }
    
    func decrement() {
        if quantity <= 1 { return }
        quantity -= 1
    }
    
}
