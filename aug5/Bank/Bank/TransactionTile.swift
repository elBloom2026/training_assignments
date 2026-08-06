//
//  TransactionTile.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct TransactionTile: View {
    let transaction: Transaction
    var body: some View {
        HStack {
            Image(systemName: transaction.img)
                    .resizable()
                    .icon(color: transaction.imgColor)
            VStack(alignment: .leading, spacing: 5) {
                Text(transaction.name)
                    .font(.system(size: 10))
                    .bold()
                HStack {
                    Text(transaction.category)
                        .font(.system(size: 9))
                }
                
            }
            .padding()
            Spacer()
            VStack(alignment: .trailing, spacing: 5) {
                Text("\(transaction.isWithdrawal ? "-" : "+")$\(transaction.amount, specifier: "%.2f")")
                    .font(.system(size: 10))
                    .bold()
                    .foregroundStyle(transaction.isWithdrawal ? .black: .green)
                Text(transaction.date, format: .dateTime.day().month().year())
                    .font(.system(size: 9))
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    TransactionTile(transaction: transactions[0])
}
