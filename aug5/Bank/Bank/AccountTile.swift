//
//  AccountTile.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct AccountTile: View {
    let account: Account
    
    var body: some View {
        HStack {
            Image(systemName: getIcon(for: account.type))
                    .resizable()
                    .icon(color: getColor(for: account.type))
            VStack(alignment: .leading, spacing: 5) {
                Text(getAccountName(for: account.type))
                    .font(.system(size: 10))
                    .bold()
                HStack {
                    Text("xxxx \(account.accountNumber.suffix(4))")
                        .font(.system(size: 9))
                    if account.type == .fixed, let date = account.date {
                        Text(date, format: .dateTime.day().month().year())
                            .font(.system(size: 8))
                    }
                }
            }
            .padding()
            Spacer()
            VStack(alignment: .trailing, spacing: 5) {
                Text("$\(account.balance, specifier: "%.2f")")
                    .font(.system(size: 10))
                    .bold()
                    .foregroundStyle(account.balance > 0 ? .black: .red)
                Text(getBalanceText(for: account))
                    .font(.system(size: 9))
            }
            Image(systemName: "chevron.right")
                .padding(.leading, 4)
        }
        .frame(maxWidth: .infinity)
    }
}

func getIcon(for type: AccountType) -> String {
    if type == .checking {
        return "building.columns"
    } else if type == .savings {
        return "building.columns"
    } else if type == .credit {
        return "creditcard.fill"
    } else {
        return "house.fill"
    }
}

func getColor(for type: AccountType) -> Color {
    if type == .checking {
        return .blue
    } else if type == .savings {
        return .green
    } else if type == .credit {
        return .red
    } else {
        return .purple
    }
}

func getAccountName(for type: AccountType) -> String {
    if type == .checking {
        return "Checking Account"
    } else if type == .savings {
        return "Savings Account"
    } else if type == .credit {
        return "Credit Card"
    } else {
        return "Fixed Deposit"
    }
}

func getBalanceText(for account: Account) -> String {
    if account.type == .fixed {
        return ""
    }
    if account.balance >= 0 {
        return "Availabale Balance"
    } else {
        return "Outstanding"
    }
}
#Preview {
    AccountTile(account: accounts[3])
}
