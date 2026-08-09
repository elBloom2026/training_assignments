//
//  CartLogic.swift
//  Login
//
//  Created by Elchanan Bloom on 8/7/26.
//

import Combine
import Foundation

class CartLogic: ObservableObject {
    static var shared = CartLogic()
    @Published var cart = Cart()
    
    private init() {
        
    }
    
    func addProduct(_ product: Product) {
        self.addProduct(product.id, quantity: 1)
    }
    
    func addProduct(_ productId: Int, quantity: Int) {
        cart.productIdsQuantities[productId, default: 0] += quantity
    }
    
    func getCartProducts() -> [Product] {
        return sampleProducts.filter {
            cart.productIdsQuantities.keys.contains($0.id)
        }
    }
    
    func removeOneProduct(_ product: Product) {
        if cart.productIdsQuantities[product.id, default: 0] == 0 {
            return
        }
        if cart.productIdsQuantities[product.id, default: 0] == 1 {
            self.removeProduct(product)
            return
        }
        cart.productIdsQuantities[product.id, default: 0] -= 1
    }
    
    func removeProduct(_ product: Product) {
        cart.productIdsQuantities[product.id] = nil
    }
    
    func getTotalPrice(productId: Int) -> Double {
        let quantity = cart.productIdsQuantities[productId, default: 0]
        let productPrice = sampleProducts.first(where: { $0.id == productId })?.price ?? 0
        return Double(quantity) * productPrice
    }
    
    func getTotalPrice() -> Double {
        getCartProducts().map { getTotalPrice(productId: $0.id) }.reduce(0, +)
    }
    
    func getTotalPriceAfterTax() -> Double {
        return getTotalPrice() * 1.08
    }
    
    func getTax() -> Double {
        return getTotalPrice() * 0.08
    }
    
    func getQuantity(productId: Int) -> Int {
        return cart.productIdsQuantities[productId, default: 0]
    }
    
    func getCount() -> Int {
        return cart.productIdsQuantities.count
    }
    
}
