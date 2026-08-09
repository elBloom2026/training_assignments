//
//  ProductPage.swift
//  Login
//
//  Created by Elchanan Bloom on 8/4/26.
//

import SwiftUI

struct ProductPage: View {
    let product: Product
    @StateObject private var cartLogic = CartLogic.shared
    @StateObject private var productLogic = ProductLogic()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                VStack {
                    Image(systemName: product.icon)
                        .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                            .foregroundColor(product.iconColor)
                            .padding()
                    Text(product.name)
                        .font(.title)
                        .bold()
                    Text("$\(product.price, specifier: "%.2f")")
                        .font(.title2)
                        .foregroundStyle(.blue)
                        .bold()
                }
                .padding()
                Spacer()
            }
            .background(Color(red: 0.96, green: 0.95, blue: 0.90))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.black, lineWidth: 0.4)
            )
            .shadow(radius: 5)
            .padding()
            
            Spacer()
                .frame(height: 50)
            HStack(spacing: 1) {
                ForEach(1...5, id: \.self) { index in
                    Image(systemName: index <= product.rating ? "star.fill" : "star")
                        .foregroundColor(.yellow)
                }
            }
            Spacer()
                .frame(height: 50)
            
            Text(product.desc)
                .padding()
                .background(Color(red: 0.96, green: 0.95, blue: 0.90))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.black, lineWidth: 0.4)
                )
            HStack {
                Text("Quantity")
                Spacer()
                ModifyQuantity(productId: product.id, increment: {
                    productLogic.increment()
                }, decrement: {
                    productLogic.decrement()
                }, value: Binding(
                    get: {
                        productLogic.quantity
                    },
                    set: { newValue in
                        productLogic.quantity = newValue
                    }))                
            }
            .padding()
            
            Button("Add to Cart") {
                cartLogic.addProduct(product.id, quantity: productLogic.quantity)
                dismiss()
            }
            .filledButton()
            
            
        }
    }
}

#Preview {
    ProductPage(product: sampleProducts[5])
}
