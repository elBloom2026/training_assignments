//
//  RouteLogic.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import Foundation
import Combine
import SwiftUI

class RouteLogic: ObservableObject {
    @Published var path: [Route] = []
    
    func move(to route: Route) {
        path.append(route)
    }
    
    @ViewBuilder
    func view(for route: Route) -> some View {
        switch route {
        case .user(let user):
            UserView(user: user)

        }
    }
    
}
