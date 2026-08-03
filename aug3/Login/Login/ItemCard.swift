//
//  ItemCard.swift
//  Login
//
//  Created by Elchanan Bloom on 8/3/26.
//

import SwiftUI

struct ItemCard: View {
    let item: Item
    var body: some View {
        VStack(alignment: .leading) {
            Text(item.name)
                .font(.title)
                .frame(maxWidth: .infinity, alignment: .center)
            Divider()
            Grid(alignment: .leading, verticalSpacing: 5) {
                GridRow {
                    Text("Price")
                        .font(.caption)
                    Text(item.price.formatted())
                }
                
                GridRow {
                    Text("Rating")
                        .font(.caption)
                    HStack(spacing: 1) {
                        ForEach(1...5, id: \.self) { index in
                            Image(systemName: index <= item.rating ? "star.fill" : "star")
                                .foregroundColor(.yellow)
                        }
                    }
                }
                
                GridRow {
                    Text("Category")
                        .font(.caption)
                    Text(item.category)
                }
                
                GridRow {
                    Text("In Stock")
                        .font(.caption)
                    Text(item.inStock ? "Yes" : "No")
                }
            }
            Divider()
            HStack(alignment: .center){
                IconText(icon: "heart.fill", color: .red, text: "Wishlist")
                IconText(icon: "cart.fill",color: .blue, text: "Buy Now")
            }
            .frame(maxWidth: .infinity)
            
        }
        .padding(.all, 16)
        .border(.black)
    }
}

struct IconText: View {
    let icon: String
    let color: Color
    let text: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(color)
            Text(text)
        }
    }
}
#Preview {
    ItemCard(
        item: Item(name: "iPhone 17", price: 1299.0, rating: 4, category: "Electronics", inStock: true)
    )
    .padding(.horizontal, 16)
}
