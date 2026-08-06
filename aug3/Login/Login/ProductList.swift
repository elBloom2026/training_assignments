//
//  ProductList.swift
//  Login
//
//  Created by Elchanan Bloom on 8/4/26.
//

import SwiftUI

struct ProductList: View {
    var body: some View {
        List(sampleProducts) { prodact in
            NavigationLink(value: prodact) {
                HStack {
                    Image(systemName: prodact.icon)
                        .foregroundColor(prodact.iconColor)
                    Text(prodact.name)
                }
            }
        }
        .navigationTitle("Products")
        .navigationDestination(for: Product.self) { product in
            ProductPage(product: product)
        }
    }
        
    
}

#Preview {
    ProductList()
}
