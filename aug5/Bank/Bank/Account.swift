//
//  Account.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import Foundation

enum AccountType {
    case checking
    case savings
    case credit
    case fixed
}

struct Account: Hashable, Identifiable {
    let id: Int
    let balance: Double
    let accountNumber: String
    let type: AccountType
    let date: Date?
}

let accounts = [
    Account(id: 1, balance: 125680.5, accountNumber: "33331234", type: .checking, date: nil),
    Account(id: 2, balance: 75450, accountNumber: "33335678", type: .savings, date: nil),
    Account(id: 3, balance: -18750, accountNumber: "33334321", type: .credit, date: nil),
    Account(id: 4, balance: 63000, accountNumber: "33339012", type: .fixed, date: Calendar.current.date(from: DateComponents(year: 2026, month: 7, day: 12))),
]
