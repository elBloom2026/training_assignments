//
//  ContentView.swift
//  Login
//
//  Created by Elchanan Bloom on 8/3/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var loginLogic = LoginLogic()
    @StateObject var routeLogic = RouteLogic.shared
    @StateObject var cartLogic = CartLogic.shared

    var body: some View {
        NavigationStack(path: $routeLogic.path) {
            VStack {
                TextField("Username", text: $loginLogic.username)
                SecureField("Password", text: $loginLogic.password)
                Button(loginLogic.loginButtonText) {
                    loginLogic.login()
                }
                !loginLogic.errorMessage.isEmpty ? Text(loginLogic.errorMessage)
                    .foregroundStyle(.red): nil
            }
            .padding()
            .navigationDestination(for: Route.self) { routeDestination in
                routeLogic.view(for: routeDestination)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button {
                                routeLogic.move(to: .cart)
                            } label: {
                                Image(systemName: "cart")
                            }
                            .badge(cartLogic.getCount())
                        }
                    }
            }
            
        }
    }
}

#Preview {
    ContentView()
}
