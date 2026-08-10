//
//  CartPage.swift
//  Login
//
//  Created by Elchanan Bloom on 8/7/26.
//

import SwiftUI

struct CartPage: View {

    var body: some View {
        chooseView()
            .navigationBarTitle("Cart")
    }
}

@ViewBuilder
private func chooseView() -> some View {
    @StateObject var cartLogic: CartLogic = CartLogic.shared
    if cartLogic.cart.productIdsQuantities.isEmpty {
        EmptyCartView()
    } else {
        FullCartView(isCart: true)
    }
}

#Preview {
    CartPage()
}
