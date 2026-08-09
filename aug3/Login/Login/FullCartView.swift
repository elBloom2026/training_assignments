//
//  FullCartView.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//

import SwiftUI

struct FullCartView: View {
    let isCart: Bool
    @StateObject var cartLogic = CartLogic.shared
    @StateObject var routeLogic = RouteLogic.shared
    var body: some View {
        ForEach(cartLogic.getCartProducts()) { product in
            CartProductTile(product: product, isChangable: isCart)
        }
        Spacer()
        VStack(spacing: 10) {
            HStack {
                Text("Subtotal")
                    .font(.title)
                    .bold()
                Spacer()
                Text("$\(cartLogic.getTotalPrice(), specifier: "%.2f")")
                    .font(.title)
                    .bold()
            }
            .padding(.horizontal)
            HStack {
                Text("Shipping")
                    .font(.title)
                    .bold()
                Spacer()
                Text("FREE")
                    .font(.title)
                    .foregroundStyle(.green)
                    .bold()
            }
            .padding(.horizontal)
            HStack {
                Text("Tax (8%)")
                    .font(.title)
                    .bold()
                Spacer()
                Text("$\(cartLogic.getTax(), specifier: "%.2f")")
                    .font(.title)
                    .bold()
            }
            .padding(.horizontal)
            Divider()
            HStack {
                Text("Total")
                    .font(.largeTitle)
                .bold()
                Spacer()
                Text("$\(cartLogic.getTotalPriceAfterTax(), specifier: "%.2f")")
                    .font(.largeTitle)
                    .foregroundStyle(.blue)
                    .bold()
            }
            .padding(.horizontal)
            .padding(.vertical, 20)
            
            Button(isCart ? "Checkout": "Place Order") {
                if isCart {
                    routeLogic.move(to: .checkout)
                } else {
                    routeLogic.move(to: .placeOrder)
                }
            }
            .filledButton()
            
        }
    }
}

#Preview {
    FullCartView(isCart: true)
}
