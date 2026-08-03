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
    var body: some View {
        VStack {
            TextField("Username", text: $username)
            SecureField("Password", text: $password)
            Button(loginButtonText) {
                if username.isEmpty || password.isEmpty {
                    errorMessage = "Please enter username and password"
                } else {
                    loginButtonText = "Logging in..."
                }
            }
            !errorMessage.isEmpty ? Text(errorMessage)
                .foregroundStyle(.red): nil
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
