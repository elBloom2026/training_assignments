//
//  SwiftUIView.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct HomeScreen: View {
    let name: String
    var body: some View {
        Dashboard(name: name) {
            ScrollView {
                Card(color: LinearGradient(
                    colors: [Color(red: 0.2, green: 0.5, blue: 1.0), Color(red: 0.45, green: 0.3, blue: 0.90)],
                    startPoint: .leading,
                    endPoint: .trailing
                ), title: "Total Balance", titleColor: .white,
                     titleIcon: "eye",  actionIcon: "ellipsis") {
                    AccountSummary()
                }
                Card(title: "Quick Actions") {
                    QuickActions(quickActions: quickActions)
                }
                Card(title: "Accounts", actionText: "View All") {
                    Accounts(accounts: accounts)
                }
                Card(title: "Recent Transactions", actionText: "View All") {
                    Transactions(transactions: transactions)
                }
            }
        }
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    HomeScreen(name: "El")
}
