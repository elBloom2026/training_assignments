//
//  Dashboard.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//

import SwiftUI


struct Dashboard<Content: View>: View {
    let name: String
    let content: Content
    
    init(name: String, @ViewBuilder content: () -> Content) {
        self.name = name
        self.content = content()
    }
    
    var body: some View {
        VStack {
            HStack {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Good Morning, \(name)")
                        .font(.subheadline)
                        .bold()
                    //            Spacer()
                    Text("Here's what's happening with\n your finances today")
                        .font(.caption2)
                }
                .padding(.leading, 20)
                Spacer()
                Image(systemName: "bell")
                    .resizable()
                    .frame(width: 24, height: 24)
                Text(name.capitalized.prefix(1))
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .frame(width: 50, height: 50)
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(Circle())
                    .padding()
            }
            content
        }
    }
}
