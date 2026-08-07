//
//  ContentView.swift
//  Login
//
//  Created by Elchanan Bloom on 8/3/26.
//

import SwiftUI

struct ContentView: View {
    @State var username: String = ""
    @State var password: String = ""
    @State var errorMessage: String = ""
    @State var loginButtonText: String = "Login"
    @State var isLoggedIn: Bool = false
    
    @State private var navigationPath = NavigationPath()
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack {
                TextField("Username", text: $username)
                SecureField("Password", text: $password)
                Button(loginButtonText) {
                    if username.isEmpty || password.isEmpty {
                        errorMessage = "Please enter username and password"
                    } else {
                        loginButtonText = "Logging in..."
                        errorMessage = ""
                        navigationPath.append(Route.productList)
                    }
                }
                !errorMessage.isEmpty ? Text(errorMessage)
                    .foregroundStyle(.red): nil
            }
            .padding()
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .productList:
                    ProductList()
                case .productDetails(let product):
                    ProductPage(product: product)
                }
            }
            
        }
    }
}

#Preview {
    ContentView()
}
