//
//  Accounts.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct Accounts: View {
    let accounts: [Account]
    
    var body: some View {
        VStack {
            ForEach(Array(accounts.enumerated()), id: \.element.id) { index, account in
                    AccountTile(account: account)
                if index != accounts.count - 1 {
                    Divider()
                }
            }
        }
    }
}

#Preview {
    Accounts(accounts: accounts)
}
