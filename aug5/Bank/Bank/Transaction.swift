//
//  Transaction.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import Foundation
import SwiftUI

struct Transaction: Identifiable {
    let id: Int
    let name: String
    let category: String
    let amount: Double
    let date: Date
    let img: String
    let imgColor: Color
    let isWithdrawal: Bool
}

let transactions: [Transaction] = [
    Transaction(id: 1, name: "Amazon India", category: "Shopping", amount: 1549, date: Calendar.current.date(from: DateComponents(year: 2024, month: 5, day: 15))!, img: "storefront",imgColor: .orange, isWithdrawal: true),
    Transaction(id: 2, name: "Salary Credited", category: "Income", amount: 120450, date: Calendar.current.date(from: DateComponents(year: 2024, month: 5, day: 15))!, img: "dollarsign.bank.building", imgColor: .green, isWithdrawal: false),
    Transaction(id: 3, name: "Zomato", category: "Food & Dining", amount: 420, date: Calendar.current.date(from: DateComponents(year: 2024, month: 5, day: 15))!, img: "fork.knife.circle", imgColor: .brown, isWithdrawal: true),
]
