//
//  Transactions.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct Transactions: View {
    let transactions: [Transaction]
    var body: some View {
        VStack {
            ForEach(Array(transactions.enumerated()), id: \.element.id) { index, transaction in
                    TransactionTile(transaction: transaction)
                if index != transactions.count - 1 {
                    Divider()
                }
            }
        }
    }
}

#Preview {
    Transactions(transactions: transactions)
}
