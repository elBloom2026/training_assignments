//
//  QuickActions.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI

struct QuickActions: View {
    let quickActions: [QuickAction]
    
    let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 4)
    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(quickActions, id: \.self) { quickAction in
                VStack {
                    Image(systemName: quickAction.icon)
                        .resizable()
                        .icon(color: quickAction.iconColor)
                    Text(quickAction.name)
                        .font(.system(size: 8))
                }
            }
        }
    }
}

#Preview {
    QuickActions(quickActions: quickActions)
}
