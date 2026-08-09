//
//  CartProductTile.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//

import SwiftUI

struct CartProductTile: View {
    let product: Product
    let isChangable: Bool
    @StateObject var cartLogic = CartLogic.shared
    var body: some View {
        HStack {
            Image(systemName: product.icon)
                .resizable()
                .icon(color: product.iconColor)
            VStack(alignment: .leading) {
                Text(product.name)
                    .font(.headline)
                if isChangable {
                    Text("$\(product.price, specifier: "%.2f")")
                        .foregroundStyle(.blue)
                } else {
                    Text("Qty: \(cartLogic.getQuantity(productId: product.id))")
                }
                if isChangable {
                    ModifyQuantity(
                        productId: product.id,
                        increment: { cartLogic.addProduct(product) },
                        decrement: { cartLogic.removeOneProduct(product) },
                        value: Binding(
                        get: {
                            cartLogic.cart.productIdsQuantities[product.id] ?? 0
                        },
                        set: { newValue in
                            cartLogic.cart.productIdsQuantities[product.id] = newValue
                        }
                    ))
                }
            }
            .padding(.leading)
            Spacer()
            VStack(spacing: 10) {
                if isChangable {
                    Button {
                        cartLogic.removeProduct(product)
                    } label: {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                    }
                }
                Text("$\(cartLogic.getTotalPrice(productId: product.id), specifier: "%.2f")")
            }
        }
        .padding()
        Divider()
    }
}

#Preview {
    CartProductTile(product: sampleProducts[1], isChangable: true)
}
