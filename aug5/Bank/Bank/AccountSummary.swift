//
//  AccountSummary.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct AccountSummary: View {
    var body: some View {
        VStack(alignment: .leading) {
            VStack {
                Text("$245,680.50")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .bold()
                Text("\(Text("^ 4.35 %").foregroundStyle(.green)) from last month")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                
            }
            .padding()
            Divider()
            HStack {
                Image(systemName: "tray.and.arrow.down")
                    .resizable()
                    .icon(color: .green)
                VStack(alignment: .leading, spacing: 5) {
                    Text("Income")
                        .font(.caption)
                        .foregroundStyle(.white)
                    Text("$120,450")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                }
                Divider()
                Image(systemName: "arrow.up.left.and.down.right.and.arrow.up.right.and.down.left")
                    .resizable()
                    .icon(color: .red)
                VStack(alignment: .leading, spacing: 5) {
                    Text("Expenses")
                        .font(.caption)
                        .foregroundStyle(.white)
                    Text("$85,230")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                }
                    
            }
        }
    }
}

#Preview {
    AccountSummary()
}
