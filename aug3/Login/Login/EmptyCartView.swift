//
//  EmptyCartView.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//

import SwiftUI

struct EmptyCartView: View {
    @StateObject var routeLogic = RouteLogic.shared
    var body: some View {
        VStack {
            Image(systemName: "cart.fill")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100, height: 100)
                .padding(50)
                .background(.blue.opacity(0.3))
                .foregroundColor(.accentColor)
                .clipShape(Circle())
                .padding()
            Text("Your cart is empty")
                .font(.title)
                .bold()
            Text("Looks like you haven't added \nany items to your cart yet.")
                .multilineTextAlignment(.center)
                .font(.body)
                .foregroundColor(.secondary)
                .padding()
            Button("Continue Shopping") {
                routeLogic.path.removeAll()
                routeLogic.move(to: .productList)
                
            }
            .filledButton()
            
        }
    }
}

#Preview {
    EmptyCartView()
}
