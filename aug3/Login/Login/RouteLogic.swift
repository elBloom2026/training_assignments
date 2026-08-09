//
//  RouteLogic.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//

import SwiftUI
import Combine



class RouteLogic: ObservableObject {
    static let shared = RouteLogic()
    @Published var path: [Route] = []
    
    private init() {
    }
    
    
    @ViewBuilder
    func view(for route: Route) -> some View {
        switch route {
        case .productList:
            ProductList()
        case .productDetails(let product):
            ProductPage(product: product)
        case .cart:
            CartPage()
        case .checkout:
            CheckoutPage()
        case .placeOrder:
            EmptyView()
        }
        
        
    }
    
    func move(to route: Route) {
        path.append(route)
    }
}
