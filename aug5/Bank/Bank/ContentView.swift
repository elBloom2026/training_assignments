//
//  ContentView.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct ContentView: View {
    @State private var path = NavigationPath()
    @State var name = ""
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                TextField("Name", text: $name)
                Button("Login") {
                    path.append(Route.home)
                }
            }
            .padding()
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .home:
                    HomeScreen(name: name)
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
}
