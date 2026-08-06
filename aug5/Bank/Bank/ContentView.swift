//
//  ContentView.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct ContentView: View {
    @State var name = ""
    @State var isLoggedIn = false
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Name", text: $name)
                Button("Login") {
                    isLoggedIn = true
                }
            }
            .padding()
            .navigationDestination(isPresented: $isLoggedIn) {
                HomeScreen(name: name)
            }
        }
        
    }
}

#Preview {
    ContentView()
}
