//
//  LoginLogic.swift
//  Login
//
//  Created by Elchanan Bloom on 8/7/26.
//

import Foundation
import Combine
import SwiftUI

class LoginLogic: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String = ""
    @Published var loginButtonText: String = "Login"
    
    let routeLogic = RouteLogic.shared
    
    func login() {
        if username.isEmpty || password.isEmpty {
            errorMessage = "Please enter username and password"
        } else {
            loginButtonText = "Logging in..."
            errorMessage = ""
            routeLogic.move(to: .productList)
        }
    }
    
}
