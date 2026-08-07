//
//  LoginPage.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/6/26.
//

import SwiftUI

struct LoginPage: View {
    
    @Binding var name: String
    @Binding var path: NavigationPath
    var body: some View {
        VStack {
            TextField("Name", text: $name)
            Button("Login") {
                path.append(Route.home)
            }
        }
        .padding()
    }
}

#Preview {
//    LoginPage()
}
