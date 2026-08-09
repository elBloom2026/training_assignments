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
            NavigationLink(value: Route.productDetails(prodact)) {
                HStack {
                    Image(systemName: prodact.icon)
                        .foregroundColor(prodact.iconColor)
                    Text(prodact.name)
                }
            }
        }
        .navigationTitle("Products")
        
    }
        
    
}

#Preview {
    ProductList()
}
