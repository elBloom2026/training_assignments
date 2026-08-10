//
//  ContentView.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var routeLogic = RouteLogic()
    
    var body: some View {
        NavigationStack(path: $routeLogic.path) {
            UsersView()
                .navigationDestination(for: Route.self) { route in
                    routeLogic.view(for: route)
                    
                }
        }
    }
}

#Preview {
    ContentView()
}
