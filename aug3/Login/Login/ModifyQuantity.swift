//
//  ModifyQuantity.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//

import SwiftUI

struct ModifyQuantity: View {
    var productId: Int
    var increment: () -> Void
    var decrement: () -> Void
    @Binding var value: Int
    @StateObject var cartLogic: CartLogic = .shared
    var body: some View {
        HStack {
            Button {
                decrement()
            } label: {
                Image(systemName: "minus.square")
            }
            TextField("Quantity", value: $value
                      , formatter: {
                let nf = NumberFormatter()
                nf.minimum = 0
                return nf
            }())
                      
                .frame(width: 50)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)
                .multilineTextAlignment(.center)
            Button {
                increment()
            } label: {
                Image(systemName: "plus.square")
            }
        }
    }
}

#Preview {
//    ModifyQuantity()
}
