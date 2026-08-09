//
//  CheckoutPage.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//

import SwiftUI

struct CheckoutPage: View {
    var body: some View {
        FullCartView(isCart: false)
        .navigationTitle("Checkout")
    }
}

#Preview {
    CheckoutPage()
}
