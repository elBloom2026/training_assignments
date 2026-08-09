//
//  Route.swift
//  Login
//
//  Created by Elchanan Bloom on 8/4/26.
//

import Foundation
import Combine
import SwiftUI

enum Route: Hashable {
    case productList
    case productDetails(Product)
    case cart
    case checkout
    case placeOrder
}
