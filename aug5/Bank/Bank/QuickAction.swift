//
//  QuickAction.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import Foundation
import SwiftUI

struct QuickAction: Hashable {
    let name: String
    let icon: String
    let iconColor: Color
}

let quickActions: [QuickAction] = [
    QuickAction(name: "Send Money", icon: "paperplane", iconColor: .blue),
    QuickAction(name: "Add Money", icon: "plus.app", iconColor: .green),
    QuickAction(name: "Pay Bills", icon: "newspaper", iconColor: .yellow),
    QuickAction(name: "Mobile Recharge", icon: "smartphone", iconColor: .purple),
    QuickAction(name: "Bank Transfer", icon: "building.columns", iconColor: .green),
    QuickAction(name: "Fixed Deposit", icon: "printer", iconColor: .yellow),
    QuickAction(name: "Scan & Pay", icon: "qrcode.viewfinder", iconColor: .purple),
    QuickAction(name: "More", icon: "ellipsis", iconColor: .blue)
]
